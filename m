Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553449;
	b=a4Sn5sUJX4JWWB8VeonDqCOftGlUM+qq8PL+SQt8s0nqpxQEd4r4No+hffDGIiTABXSo
	 j2FZ08VMLVd/d+BwPFe5naHHpQbPqfLl4P4FNmxxuv6fUvwqaIr3Wj8pbWPVFejuQ95/U
	 x2KG8KlYSd/f/v+d9R1+U/52bDFQD5sIUS6gu90OQns4vpCWd8W3f8wPSOgCXUlYVu070
	 s/wqKQTG25vE8d8adjsTs5/0ln06eARtz5ZbIUOsVDI4vJf5kYqC3udmZnU86qaE200gJ
	 KoMbQtN+tCclFkUOUqLBoT9pfULhDafhzk9XwL/Jz8lx+ck4N2SlPOFiHcKNB3O/h6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553449;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=HIhVaKhn7KyjkcfttBP6th8Y2dyS4IIeuLS0rAQLRpQ=;
	b=MHa75JB91zLHNYKQ+uwQTn+z8pPxxgSvZS8lCYdkzMEn0UvfiThmYAnFLhKSXrRfaNz+
	 UlrY9Mq7gFX10GEzQcpJSE25B40xEQAsgxRtmoBf9thHGGBBnVUmKphRD8oa+ba2yalnn
	 Ip6f7uTBuM7clqPlqsNrrDPPkQXtCiNk+SFTeIj8L9SzCpfxgmhCUiqChPr7D9yclfrvJ
	 e3YBouQkHBejVpJu5CHrkZJyFdYe843aB4Le9OcoVqZ+VSIh9hemfOI5xKWf/8VE2HGYp
	 aELvxAT+UAntIqLfFmYGsFNvI7axFhBXmDEg2UAsy/SrcnavzePTUahY7fLUsdcoGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc2iCUAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19617606A332;
	Fri, 18 Dec 2026 00:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc2iCUAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A8A1F000DB;
	Fri, 18 Dec 2026 00:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553449;
	bh=HIhVaKhn7KyjkcfttBP6th8Y2dyS4IIeuLS0rAQLRpQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mc2iCUAuC8Qr7BdtDvvlb8YANw9T9rOCiLXUr/qUwouH0dkrkvVDyD+wgIgsolGJL
	 /G8IDcD8P/Pz5lAjTYWFO8rM5Xwp4qjKS/j4AADQU3hbEMu8s9K0yYwJNpWFmCLl7H
	 tnqQVw2bopX9jJpPhYJM7QI2Lc31A9IG2hIIrhqYuryR9zjEp/G7sFbT/jkEgJ1tJ9
	 xwOfjD7TdDKAu5+oSMP8oYUZJyQ3ImOtUtw1ZRrf3orXnRw/QtsjIbJjqmYADjt9j3
	 s8TlHHoKvIMknTWb48/a3akwBN/Cc70DiHAB3bfpO2PN8iF+tORYwRZEKcVAoEa10O
	 bME5DfupfLLyw==
Content-Type: multipart/mixed; boundary="===============1213583714573923640=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0e39eb14dd0134258522aff0b42b07552d3e7689b125b944d174aaa96bdcafac@mail.kernel.org>
In-Reply-To: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
References: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:04 +0000 (UTC)

--===============1213583714573923640==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops

TL;DR:
- Redefining target_fd 0 in an already-shipped UAPI may silently attach
  struct_ops to the namespace root (all TCP, system-wide OOM) or fail with
  -EPERM
- Commit message omits the CAP_SYS_ADMIN requirement and its rationale

>     bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops
>
>     When a target fd is not provided (0) in cgroup_bpf_struct_ops_attach(),
>     use the root of the caller's cgroup namespace instead of interpreting
>     the 0 as an fd.
>
>     This lets bpftool's generated light-skeleton attach helper attach
>     preloaded cgroup struct_ops policies through the standard
>     BPF_LINK_CREATE path without needing to look up the fd of the root
>     cgroup.
>
>     Based on a prototype patch from Alexei Starovoitov.
>
>     Suggested-by: Alexei Starovoitov <ast@kernel.org>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

The commit message does not mention that target_fd == 0 now fails with
-EPERM unless the caller has CAP_SYS_ADMIN, and gives no reason for that
requirement.

capable() checks against init_user_ns, but the target it guards is
namespace-relative: cgroup_get_from_path("/") resolves the root of the
caller's cgroup namespace.

The explicit-fd path to the same cgroup has no such check.  A caller holding
a BPF token can create the struct_ops map (map_create_alloc() checks
bpf_token_capable(token, CAP_BPF)), open its namespace root directory and
pass that fd, and neither bpf_struct_ops_link_create() nor
cgroup_bpf_struct_ops_attach() checks a capability on that path.  The same
caller in a user namespace gets -EPERM for target_fd == 0.

Could the changelog state the CAP_SYS_ADMIN requirement and why it is
checked in init_user_ns?  If the intent is only to prevent an accidental
namespace-wide attach through bpf_map__attach_struct_ops() (which always
passes 0), the changelog should say so.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d..7e0cb8390bdb 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c

[ ... ]

> @@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
>  		return err;
>  	}
>
> -	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
> +	/* If no target_fd is given, use the root of the caller's cgroup namespace */
> +	if (attr->link_create.target_fd) {
> +		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
> +	} else if (!capable(CAP_SYS_ADMIN)) {
> +		err = -EPERM;
> +		goto cleanup;
> +	} else {
> +		cgrp = cgroup_get_from_path("/");
> +	}

Is it ok to change the meaning of target_fd == 0 for an existing UAPI?

Cgroup struct_ops attach through BPF_LINK_CREATE (369d9dcd8fb8 "bpf: Add
infrastructure to support attaching struct_ops to cgroups", with bpf_tcp_ops
from 5ac77ae32940 as an in-tree user) is already in v7.4-rc1.  There,
link_create.target_fd == 0 is resolved like any other descriptor, via
cgroup_get_from_fd(0), and fd 0 is a valid descriptor.

A process that has closed stdin and then opens a cgroup2 directory gets fd
0, and libbpf passes an application-supplied cgroup fd through unchanged:

bpf_map__attach_cgroup_opts()
  bpf_link_create(map->fd, cgroup_fd, BPF_STRUCT_OPS, ...)

libbpf's ensure_good_fd() covers only fds that libbpf creates itself.

With this patch, the same call:

- succeeds for a CAP_SYS_ADMIN caller, but attaches the struct_ops to the
  root of the caller's cgroup namespace instead of the requested cgroup.
  For bpf_tcp_ops that means every TCP socket; for bpf_oom_ops, system-wide
  OOM handling.

- fails with -EPERM for a caller without CAP_SYS_ADMIN, where it worked
  before.

This also leaves BPF_LINK_CREATE with two meanings for one field.
cgroup_bpf_link_attach() still does
cgroup_get_from_fd(attr->link_create.target_fd) with no zero special case,
so target_fd == 0 is fd 0 when a cgroup prog link is created and "namespace
root" when a cgroup struct_ops link is created.

The commit message says 0 is no longer interpreted as an fd, but does not
address that this value already shipped in a release with fd semantics.

Would an explicit flag in link_create.flags be a better fit, the way
BPF_F_TOKEN_FD makes token_fd optional without giving up fd 0?  Requiring
callers to pass the namespace root fd would also avoid the silent
retargeting.  bpf_iter_attach_cgroup() does treat cgroup_fd == 0 as
cgroup_get_from_path("/"), but that iterator had the sentinel from its first
release.

No later commit in the series changes this, and later commits (the oomd
preload loaders and test_oomd_reactive) rely on the target_fd == 0
semantics.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1213583714573923640==--
