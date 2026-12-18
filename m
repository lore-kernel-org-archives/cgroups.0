Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552336;
	b=xjcUtr1TQ6T4MeFZFAN2dQ6zUobphgu2hVGzM67XxgMMTejIenkDSPIuFxly/mNFxXeH
	 Me2l9Z01RcuuqYI/OvlB+V0kkiqRMFMBeo7Hw5Be8Bs5G7Lm9NKQ6ceEcTnShRc1odCzH
	 Rrafk7YTukSQQhrbL2Kq5QWu5mRBccgNe6Ra+tQ4ohPhtjllmEOJpSO5hpuhnoOmZwU6h
	 TIPtVyA4q+TydnAFVBQAe6OaDxvIApz4lxtkC7lTqy+dHqhfeWOrciG8TGc7atm6sK8hZ
	 uKreOb+XfaEjzgyKQFv0UkreYdI+RMVhnwI2QlxEijxDjt+wECO6Dyx9SnzrK4GzvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552336;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=mGBTR6Z6M4vRlfNA2qyobck29UOg6ssiT1Rq/HL3WZc=;
	b=reV7AVHj6EDH+04w+17huQKu10TAqQmQoC2pJIkcR4u1kUZgVSrsy+63uao2b0Ojz86O
	 0XcbHoYeIFsmdaZ/yamJQlrfli1BjCWpuzfJgdrWYOTBicVeBESFgpEJYSJbFa1vO+hhJ
	 DiamL0g1H4QPhxAJ/dPWker01svs4B4hdzQPnr+wUQBDLd+yd6+Ypgy07+o9HaxN9fF7L
	 Wk+TcTh5kancAh79wJ/MEa0tYoo85CVahxAyfDuIBm8/v+OvCeDU0Ue5b4veNiNRJiz0D
	 p6OaHoofzg41dXzp5k7c7lVJTYRTp4KAEqSUsmMe9Xn1TC++nRREC73M/uohBJu72SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SszsaEf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CB0606A323;
	Fri, 18 Dec 2026 00:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SszsaEf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3681F000DE;
	Fri, 18 Dec 2026 00:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552335;
	bh=mGBTR6Z6M4vRlfNA2qyobck29UOg6ssiT1Rq/HL3WZc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SszsaEf//tSrKYge6tM3/rgWF3siYRZfDQPj2Mb9Fs73D0GCFQQOl8ksQQo2JFAIN
	 kI9esV0DoNH2XAaRlKx7rmG7bNCRM6y1ykMt+fz9+oSb2Bt4JF7mkYF0ThsPfFRIUR
	 w+YqF6MBlVL/ucTV70uID9zvAbA+WGUwqFoy6LNcIXHgE+QksIHcYYb2xfXQwPRhCV
	 Pj+WbzSbTVpfyV2sOOqgZ7Vm4/qqMelK7bym3mo+co600ZcDSdNZDkgF6+HMj2UL1Q
	 vtPU4ZDn0xNwLs1ljnQetzI2uc09tzcE73BEjv/iCPlGPUD69n4NbDTbc1d2pRmzk+
	 k7n3oUQqRWN4Q==
Content-Type: multipart/mixed; boundary="===============1667680917375280507=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <37dafdedc22f02c48a29fd7a61d254e0ae651951b4df0368bc5c4013d0a062bb@mail.kernel.org>
In-Reply-To: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
References: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 19/36] bpf, preload: add generic bpffs map-preload registration API
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:31 +0000 (UTC)

--===============1667680917375280507==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload: add generic bpffs map-preload registration API

TL;DR: Nit only, not a bug: bpf_pin_map_in_bpffs() and the per-map loop in
populate_bpffs() nearly duplicate the existing link-pinning code in
kernel/bpf/inode.c; could they share a helper?

> diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
> --- a/kernel/bpf/inode.c
> +++ b/kernel/bpf/inode.c

[ ... ]

> @@ -493,6 +493,21 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
>  	return ret;
>  }
>  
> +static int bpf_pin_map_in_bpffs(struct dentry *parent,
> +			      const char *name, struct bpf_map *map)
> +{
> +	umode_t mode = S_IFREG | S_IRUSR | S_IWUSR;
> +	struct dentry *dentry;
> +	int ret;
> +
> +	dentry = simple_start_creating(parent, name);
> +	if (IS_ERR(dentry))
> +		return PTR_ERR(dentry);
> +	ret = bpf_mkmap(dentry, mode, map);
> +	simple_done_creating(dentry);
> +	return ret;
> +}

this isn't a bug, but bpf_pin_map_in_bpffs() looks nearly identical to
bpf_iter_link_pin_kernel() just above it.  The differences are the mode
and the object constructor (bpf_mkmap() here versus bpf_mkobj_ops() with
&bpf_link_iops there).

Since bpf_mkmap() has the same signature as bpf_mkprog() and bpf_mklink(),
could both callers share one helper that takes the mode, the object and a
bpf_mk* callback?

The per-map loop in populate_bpffs() also repeats the link loop above it
(take a reference, pin, put the reference on error).


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1667680917375280507==--
