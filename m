Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493481;
	b=BQPD/oaI7bMmH7OUyjhL3W+eOcB1SO/sCIS4pItZpzmZ9Z//AxBbA06ZoqOaOskiP8fh
	 ag2ck8esmnFpGqP7L05Cn4c8ATDSMXKfoVRIC2IfaWU4jnJQqOO4qbWtL8DKJIZZQFLlg
	 N0ZYnegonxlmVNY4VSo/MR/s/MzLkF8F/xrDibWcMMiXaH9E+JWiKCNhQysOfHfuyMVl9
	 m0t01iRtfRI6QSQ/rASagXvxWQ1pSzIz31TCGZ0/Ic18pB6pXV8fVB7pvl0e4tRcNs2CZ
	 LLAk9ua0VsWcORdIuEi/H+NJfCkDJZQvCEAX885LAwBq25iSEjbDRahStKFglX1MP5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493481;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ecC0/i9vc3/Ge+/cmK+eq4WLi6cxcVENL1rt8WFy3Gs=;
	b=iSiYYvFol0xXBSYv6kyIntR1KbbhVrwBd3NqM+3sgsQ1gC1SiiyhPEENwWr0Ii25BzfN
	 2v42pYIFv46Ru6DqHqsd7eWkkmFE3WU4PyKGff4NSZGPfPFMh6pzSyV6wVC3qTBqKh16D
	 gNg2v9TEc+oNHJm4lCyQjjefvIXTYZY5gf82RsY5rRcgRbkEKoKF88VFA0PX5Yw56ZDFX
	 kZrgijew/1nVn1dCyPL2ZF+h+G1o8A2h/ccp6I7mJqD22UN22xOrqrMXfCwStfqg285cX
	 1TVxwnEaB+1Ephw/sKHUqYbVvh1zHUAlfHrWJmhIEXgpN4ouWeaMERocY44CkJvl4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVrP1eSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51264606A68A;
	Thu, 17 Dec 2026 07:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVrP1eSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B75B1F01564;
	Thu, 17 Dec 2026 07:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493480;
	bh=ecC0/i9vc3/Ge+/cmK+eq4WLi6cxcVENL1rt8WFy3Gs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=XVrP1eSWJGRIHHBzRS5IgKEBNWkuuOT+xNBTLAuQ3CabrMAa3EU5GqxhwsMX9C/FW
	 pz8aGLR96fGKjbCs7CucfSdRpq2J1Mn6rYrEp7Gjs/HonSTmdfD8fSjVxMpiXpBh7P
	 NpjhEI1OVJb854hW/uKD578uMInyr3Rt6AbNfZj10rNu5vHYQXTtGFrI6o94P5Ye4Q
	 yEYTu8Gf9BT3ZX680kYXshuF8jB6K+gVxy9h8L0jr6RpWbGZMMYlIty34mHY1YncFd
	 VjKjQSWkhanDnoDy5g0/7iAluX10lHBqyBhRwRDkckOKumj2VgNrpvF4g0i6N36cgx
	 vnew7wHt1Xm3w==
Content-Type: multipart/mixed; boundary="===============2727818492791952956=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ac977711749526747a37fb0797f2a439e5ae2a68bebf0471433cca3fc999f9cf@mail.kernel.org>
In-Reply-To: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
References: <58259e8c149d4128232d73fdced3a1f9899de2d3.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 4/6] selftests/bpf: add a prog_tests runner for memcg_ops_lockholder
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,muchun.song@linux.dev,jp.kobryn@linux.dev,akpm@linux-foundation.org,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,kpsingh@kernel.org,chen.dylane@linux.dev,yatsenko@meta.com,leon.hwang@linux.dev,a.s.protopopov@gmail.com,ameryhung@gmail.com,tklauser@distanz.ch,eyal.birger@gmail.com,rongtao@cestc.cn,haoluo@google.com,peterz@infradead.org,ojeda@kernel.org,nathan@kernel.org,kees@kernel.org,tj@kernel.org,jeffxu@chromium.org,mkoutny@suse.com,kernel@jfarr.cc,brauner@kernel.org,rdunlap@infradead.org,brgerst@gmail.com,masahiroy@kernel.org,willemb@google.com,kerneljasonxing@gmail.com,paul.chaignon@gmail.com,lance.yang@linux.dev,jiayuan.chen@linux.dev,emil@etsalap
 atis.com,ihor.solodrai@linux.dev,baohua@kernel.org,geliang@kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org
Cc: zhuhui@kylinos.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:34 +0000 (UTC)

--===============2727818492791952956==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: add a prog_tests runner for memcg_ops_lockholder

TL;DR: Comment, file header and commit message may be inaccurate: the kernfs
notify worker likely holds only kernfs_supers_rwsem, not both kernfs locks.
The test itself still works.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c

[ ... ]

> +	/*
> +	 * The notify worker delivers with both kernfs locks held for read, and
> +	 * inotify_init1() records the memcg this task is in as the one that
> +	 * pays for the delivery.
> +	 */
> +	if (watch_memory_events())
> +		_exit(1);

Is this comment accurate for the tree this series is based on?  The same
wording appears in the file header ("while it holds the cgroupfs locks") and
in the commit message ("the kernfs notify worker delivers the events holding
cgroupfs read locks").

Commit 23985e2b1f31 ("kernfs: don't hold kernfs_rwsem across notification
delivery") is an ancestor of this commit, and kernfs_notify_workfn() now
takes only kernfs_supers_rwsem around the fsnotify() delivery:

    down_read(&root->kernfs_supers_rwsem);
    list_for_each_entry(info, &root->supers, node) {
        ...
        fsnotify(FS_MODIFY | FS_EVENT_ON_CHILD, inode, ...);
        ...
    }
    up_read(&root->kernfs_supers_rwsem);

kernfs_rwsem is only held on the child's own mkdir()/rmdir() churn path, so
the deferrals seen from the worker come from kernfs_supers_rwsem alone.  The
test still works since the sample tracks both addresses, but should the
comment, the file header and the commit message say that the worker holds
kernfs_supers_rwsem rather than both kernfs locks?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============2727818492791952956==--
