package rbbsdk_test

import (
	"context"
	"net/http"
	"os"
	"testing"
	"time"

	sdk "github.com/lookatme01/rbb-sdk/clients/go"
)

func TestSharedContract(t *testing.T) {
	host := os.Getenv("RBB_FIXTURE_URL")
	if host == "" {
		t.Skip("Run scripts/test.sh to start the shared fixture")
	}
	cfg := sdk.NewConfiguration()
	cfg.Servers = sdk.ServerConfigurations{{URL: host}}
	cfg.HTTPClient = &http.Client{Timeout: 5 * time.Second}
	api := sdk.NewAPIClient(cfg).RbbAPI
	guest := context.Background()
	auth := context.WithValue(guest, sdk.ContextAccessToken, "test-token")
	check := func(err error) {
		t.Helper()
		if err != nil {
			t.Fatal(err)
		}
	}
	status := func(want int, res *http.Response, err error) {
		t.Helper()
		if err == nil || res == nil || res.StatusCode != want {
			t.Fatalf("expected %d and error; got %v, %v", want, res, err)
		}
	}
	discovery, _, err := api.GetApi(guest).Execute()
	check(err)
	if discovery.Version != "0.7.0" {
		t.Fatal(discovery)
	}
	forums, _, err := api.ListForums(guest).Execute()
	check(err)
	if forums.Forums[0].Lastpost.Get() != nil {
		t.Fatal(forums)
	}
	_, res, err := api.GetMe(guest).Execute()
	status(401, res, err)
	user, _, err := api.GetMe(auth).Execute()
	check(err)
	if user.Uid != 42 {
		t.Fatal(user)
	}
	first, _, err := api.ListForumThreads(auth, 9).PerPage(1).Execute()
	check(err)
	if first.Threads[0].Tid != 7 || first.Next.Get() == nil || *first.Next.Get() != "0.1.7" {
		t.Fatal(first)
	}
	second, _, err := api.ListForumThreads(auth, 9).PerPage(1).After(*first.Next.Get()).Execute()
	check(err)
	if len(second.Threads) != 0 || second.Next.Get() != nil {
		t.Fatal(second)
	}
	reply, _, err := api.CreateReply(auth, 7).CreateReplyRequest(*sdk.NewCreateReplyRequest("Hello from the SDK")).Execute()
	check(err)
	if reply.Pid != 11 {
		t.Fatal(reply)
	}
	_, res, err = api.SearchPosts(auth).Q("two words + café").Execute()
	status(429, res, err)
}
