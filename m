Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248729;
	b=4xPywpQyfhLx0Tjd/g65t4QHXcPS+ExqwvR8ML5QJbhammiQNEfzUlSK1pE8tia0sOGJ
	 x9YQ0AZlQGCTmbBYeMjPSLLxCWO5knm6Bu5pkqU6QoV+w0UKmUBZFbDBpjja3WFsp0Kk8
	 AcTF0as+OLat9rehYblNF0sZcnqS00U6DmTtEzEWixzq7iC6qHJsddok9V3lVeYsLazDT
	 ksfgEHE5OuJ7spBOzeYKAYW/mibgQ4oKTNAwy3kzuQx6Kh1IJj4I2SQxwTmy2+/AOpFgP
	 J6tQTUcOVixQI6UF97B0alx6FW+69qOjAY9jEX8ORzd6drZTJyFu9KTRZ3+farYWAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248729;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fhOiSa9j9J0FfuS/NTUGB3xwKx7FnlGHY2NxgGgfO0c=;
	b=5Cnzc0J2P4WhxW9cYTVPQKGn7jw02Z40GuTd8CXBoBfW+XFVhA3YoxeoiAAPklJUrpbt
	 C9c80esEhWgGVu1gLI2Sui01LacMNISfMhR39TMmBrA3Ls3cZ8aVkiAtSgG9IGQQ+jp9e
	 Xkvkgj39sWkER94hLIorS8tizJNwqWr74hf+ieUAXEoyMbHOTzVL1BgH5QikDQwtkb50y
	 IGmM3ovG846vfVcimZRUxOqSw9AmrqwObO2DyEYeoG/IbitinQQNp9hx/Fv9X5GapE8M0
	 5PCanxlte6H/15CPtFJdpzb31TQPqDSIL0hORyJ4slHnkfvoVxO25tUNQQcsJiy4CEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEtIiTq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3B3606A332;
	Wed,  2 Dec 2026 21:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEtIiTq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BF21F0089C;
	Wed,  2 Dec 2026 21:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248729;
	bh=fhOiSa9j9J0FfuS/NTUGB3xwKx7FnlGHY2NxgGgfO0c=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OEtIiTq7z02b34rXOmdjpRILB0iUBMAyF9UPuliRgoaY1O0F0+AbEug29uRGFg2vd
	 NAhSzCWc8e521K4aCZN4EtmdgaFLQWNTYtvfEptaqvY45eAm5OUzi8gnzv/DUu1R24
	 2X8ceMjhpDVA7xnaiSqU969N3kJgPYVBvPYUv3b4yeFLz6kCDQAl43mmeHqS4Zkuzi
	 nF8h8sWfFokW0jL+T3BSmGY9bBrJKSKsN7WA/7OBJdaidj6EeZ8Qnqvc2JLZCWW03v
	 uuSUN3ZBZtsePtn5LpRmh7y6T6K6+Nu1649rNctnL3qreeim7Yl814izWogiS3c2DX
	 8o8XNIroWyp/Q==
Content-Type: multipart/mixed; boundary="===============3413186373310783299=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1b32a0a4bbe62cb2ff6335450462becf094e1740c78a7a2bbd35fc44c6a7e366@mail.kernel.org>
In-Reply-To: <20261202210415.517651-15-bgardon@google.com>
References: <20261202210415.517651-15-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:45 +0000 (UTC)

--===============3413186373310783299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add negative and verifier tests for BPF OOM kfuncs

TL;DR: Test issue: the global proactive-kill selftest may SIGKILL unrelated
host tasks or whole cgroups (test_progs included) outside the root pid
namespace or with memory.oom.group set; the worker also isn't put in a test
cgroup.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c

[ ... ]

> +void serial_test_oom_kfunc_neg(void)
> +{

[ ... ]

> +	memory_holder_init(&worker);

[ ... ]

> +	/* Global proactive kill (origin__nullable == NULL) must succeed */
> +	args.cgroup_id = 0;
> +	args.pid = worker.pid;
> +	args.flags = 0;
> +	args.wait_on_oom_lock = 1;
> +	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_global") ||
> +	    !ASSERT_OK((int)topts.retval, "global_retval"))
> +		goto cleanup;
> +
> +	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global");

Can this global kill hit processes other than the worker?

With origin == NULL, bpf_oom_proactive_kill() skips the
mem_cgroup_task_in_hierarchy() check, so only the pid lookup and the
bpf_oom_kill_process() checks guard the victim.

proactive_kill_prog() resolves the victim with bpf_task_from_pid(), which
uses find_task_by_pid_ns(pid, &init_pid_ns).  worker.pid is the value
fork() returned in test_progs' own pid namespace.  If test_progs runs in a
non-root pid namespace, such as a privileged container, whichever host
task has that pid number gets SIGKILL and the call returns 0.  The real
worker is never signalled, so waitpid(worker.pid, ...) blocks until the
watchdog fires.

The worker is also never moved into a test cgroup, unlike test_oom.c,
test_oomd.c, test_psi.c and test_oom_proactive_kill.c, which call
setup_cgroup_environment().  It stays in test_progs' memory cgroup.  With
oc->memcg == NULL, oom_kill_process() calls mem_cgroup_get_oom_group(victim,
NULL), which walks up to the root:

    for (; memcg; memcg = parent_mem_cgroup(memcg)) {
        if (READ_ONCE(memcg->oom_group))
            oom_group = memcg;

        if (memcg == oom_domain)
            break;
    }

and then mem_cgroup_scan_tasks(oom_group, oom_kill_memcg_member, ...) sends
SIGKILL to every task in that group.  If any non-root ancestor of
test_progs' cgroup has memory.oom.group=1, for example a systemd unit with
OOMPolicy=kill, would this kill test_progs and every other process in that
cgroup?

In the usual vmtest setup (root cgroup, root pid namespace) neither case
occurs.

Would it make sense to place the worker in a cgroup created with
setup_cgroup_environment()/create_and_get_cgroup() as the sibling test
does, and either skip the global case when not in the root pid namespace,
or have the BPF program check that the task it found is the caller's child
(or use bpf_task_from_vpid())?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============3413186373310783299==--
