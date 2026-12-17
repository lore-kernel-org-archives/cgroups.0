Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493464;
	b=NSovA7ub/jwktv9dXF0evu3I48yH7UBFpDFYgLVdKigyDgTJHw0L5WtGmcOwkQQZsDFk
	 nm2iV0+GKdKa14IKDhcXbYOIrH5Uw2gvVTLBY/gnA1Q7kLvzTxip7Wz5PoxddiZs2xFep
	 ZymrBiS5jOiHWlLIZASDYyXSTZ6E8CnNzlBzkYKnwt53CNlkEfEdMpKtS93/xm2jHz9O+
	 xgB+Y6tlQSRSOITF0fylr8u69Zo+IC4wmeM0pDvJ4IM3ClFtKj+sqrpsMW07Arvq9zI+E
	 lYtDVban2xVbWvjvGTd1j4cnUy9GAaCtaUHFo1zpTGloCsxNFYZ1PzI/5ImP5IyUQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493464;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5WRrdNMv4d3DgqDDyr2aavc6Jzjyh+2zTDfK7RX5Rtg=;
	b=kqlLXhlgfDPQuxFvOT23bZRtr8ZlM7zrXHzw8JfC3OGOAumFViBwDF/G2S9qYVnwDvs6
	 iiZwBwu42WpArW6p1t70HSO1WtV8rXxntpds2ZcM/GJSFWenQvtTGk9VAKQyp3w6WsfLD
	 d62W23prTZrWhuDMCcIcnau4vvT+78GnVDvkDgm3a3aX666asAU/ujim/ketjCtDzgnEn
	 W0wUoUkLR/z4GQOz3WRbkmVI3hswrBKnBLX2GiL3swZ9yFlztJ7id+7+iYsaEwROi4cE5
	 pE0S/r7vMuKR2nLM36A3sh3l/5IGnr9SYjHwkA/jYx3nHoa1NqiOwCEWPzvkloI7kbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7hNAvCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3BB606A329;
	Thu, 17 Dec 2026 07:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7hNAvCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF641F00936;
	Thu, 17 Dec 2026 07:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493464;
	bh=5WRrdNMv4d3DgqDDyr2aavc6Jzjyh+2zTDfK7RX5Rtg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=J7hNAvCjMOTfYvfrsZOpYOOAU026p4DoIDbXeTte0+qu1Kztug6eTxvkG/h8t8zef
	 2QhNR3TqS562LJoRnxbNvyan5+ejFH3U3WUUG26uhI59zP6xOLdJ8ZVp7/ztZKDyYW
	 yyJw0JfYyMARWu/QLanpkAC76JUN1rtyOIc/9fLtaNRc3Vawk9HogOyPSdy9beWpNJ
	 QwFvLNERNMkacBK380tLRaGfNIBB130Au56V+1uv4iUWntaKt8p4LpaP7QFhqzpheV
	 OqBZiwsnBEFuUzF6VxF9dVbrMaQSmEAH2j/0TuIqrETo1gAKdd1+oVQU1oFibKpqRI
	 Kcm3KfuLKWmSA==
Content-Type: multipart/mixed; boundary="===============2554955128313523933=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <86d32937f56bb94a32c132f54c9158dbe0b449c644cf4e2b12e4799586542992@mail.kernel.org>
In-Reply-To: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
References: <5b2a777c529037f08214f136e2ceb1dcc2193a09.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 6/6] selftests/bpf: Add bpf_memcg_ops protection test
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev,ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,hannes@cmpxchg.org,mhocko@kernel.org,roman.gushchin@linux.dev,shakeel.butt@linux.dev,muchun.song@linux.dev,jp.kobryn@linux.dev,akpm@linux-foundation.org,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,kpsingh@kernel.org,chen.dylane@linux.dev,yatsenko@meta.com,leon.hwang@linux.dev,a.s.protopopov@gmail.com,ameryhung@gmail.com,tklauser@distanz.ch,eyal.birger@gmail.com,rongtao@cestc.cn,haoluo@google.com,peterz@infradead.org,ojeda@kernel.org,nathan@kernel.org,kees@kernel.org,tj@kernel.org,jeffxu@chromium.org,mkoutny@suse.com,kernel@jfarr.cc,brauner@kernel.org,rdunlap@infradead.org,brgerst@gmail.com,masahiroy@kernel.org,willemb@google.com,kerneljasonxing@gmail.com,paul.chaignon@gmail.com,lance.yang@linux.dev,jiayuan.chen@linux.dev,emil@etsalap
 atis.com,ihor.solodrai@linux.dev,baohua@kernel.org,geliang@kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org
Cc: zhuhui@kylinos.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:18 +0000 (UTC)

--===============2554955128313523933==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Add bpf_memcg_ops protection test

TL;DR: Test issue: comments and commit message say memory.events "low" counts
skips of a protected cgroup, but it counts reclaim breaking into protection.
The check may pass only by accident, and could be fragile.

> diff --git a/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c

[ ... ]

> +	/*
> +	 * Phase 2 - the same request, but now M affords all of it: elow(C)
> +	 * reaches usage, reclaim skips C as protected, and the skip shows
> +	 * up in C's memory.events.  Together with phase 1 this pins the
> +	 * request to the arbitration: same ask, different budget,
> +	 * different outcome.
> +	 */

This isn't a bug, but does memory.events "low" count skips of a protected
cgroup?  The comment here, the header comment ("C's memory.events "low"
counts the passes that skipped C as protected") and the commit message
("granted in full (reclaim skips the victim)") all describe it that way.

In shrink_node_memcgs() the skip path records no event:

    } else if (mem_cgroup_below_low(target_memcg, memcg)) {
        if (!sc->memcg_low_reclaim) {
            sc->memcg_low_skipped = 1;
            continue;
        }
        memcg_memory_event(memcg, MEMCG_LOW);
    }

MEMCG_LOW is counted only after do_try_to_free_pages() finds nothing was
reclaimed, sees memcg_low_skipped, and retries with memcg_low_reclaim = 1.
Documentation/admin-guide/cgroup-v2.rst describes the counter as the number
of times the cgroup is reclaimed even though its usage is under the low
boundary.

The ASSERT_GT(low_after, low_before, "granted_events") check below passes
only because P's subtree holds no unprotected reclaimable memory, so the
first round reclaims nothing and the memcg_low_reclaim fallback always
runs.  If another child or page cache in M ever gave the first round
something to reclaim, C would still be skipped but the counter would not
move.

Could the comments and commit message say that the counter records reclaim
breaking into C's protection after the protected round was skipped?

[ ... ]

> +	low_after = events_low(VICTIM_PATH);
> +	ASSERT_GT(low_after, low_before, "granted_events");

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============2554955128313523933==--
