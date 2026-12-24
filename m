Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109237;
	b=m5w/VSoiIrnXHBtacv2lqV5XOWIy1QrA+at1C8kEtb53rHpIQgngvRMPhWKp9clAaxD4
	 FZJKYqk2N03VHNGN1+JrrWeU4P2wt6PEtRh+Kd1mao7jRMm1qt3ZNqjI+wzHTm282B5Ix
	 Q3qOClUPPcctRFg5NYFhZWgEcDqGRhW9YPzSjZ5L2nzcxgZXMS0w3Gt3tYlxnjJDCJ++V
	 GdlgzMCpwwA17xY5faN8ITUtgXmttMTmuXmY7kVqnX0xvRpjIFcLJAGkpolnPSGHaiADV
	 PCxXSfsgeCZ/K0UtDgFgAwVej+NE3gsPPTJMpgwVT+Brk2uenRBAbpGC7i20pDGNepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109237;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gXrtbq+Tlcw6QSh8DGJXHM0XJsQucfBG/+Yyhg4cmsM=;
	b=Bw+wNSRJLgx8fF2asVoudEqY3b82nUW4u1lxkXjJ6HIJEtakAvQ9IyTH4Iuceo2F/Tcv
	 e9iwu/g34ubNkyXRvNPMHdsVGdHTp5myJXH6RnyGWEkDfQd+Y0keUhrEM6/mBCULtyabl
	 7WuWyTxqoBxi3ktz3IzzNof35Holf/cS9Rpg6qB72KOcP39jsElljl5AK2JOhC0LdEOsi
	 EIzkOsOy8JvthpAlTP/FPA8Lr4/LA8rdJb57RbXhlD4gbvC1caox0NvgMCDbHaEbBW93C
	 SvkUKN+aeIKgtynoWpFSzbKiYfcO7I7HEBad82C3gsb3x2Nk1afjWqNpRAbzPpKjiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgFf8JHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A144606A31A
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 10:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgFf8JHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9371F008B0
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 10:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109236;
	bh=gXrtbq+Tlcw6QSh8DGJXHM0XJsQucfBG/+Yyhg4cmsM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JgFf8JHVJ/9lYP8vW8nU79oBWcOBw+VEnX3POh2BnFgros90VzhUaGDIV41X8hYC4
	 cbR7QOEgLflSiLkUF4RwkIwQJZQfEHNe3Iku8jz/rrJt8MHgRFEceDlrNViGSIhr7j
	 iVNji2f4YDnZapJGJG90vfElc/LF7TkB6td8qvEjSlmPUMwWiAErnvSY0RnwAJUyme
	 ZS4I0zNbQuBqwHIXVTLjyY4Z1bib7hn+0nfyuomxtAcHwuSMb/H0Aql7bmtKGlu1if
	 qEmt2/WcFjrMYn8OIr8shEWGpZQQWiRxj/p3x9F8hKsoZ56VQvLx+uFMmn87J5DXMQ
	 D+5xcf4FLLfMg==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952968a0784so277291985a.1
        for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 02:47:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkfuzbDIYSoCoDgmdNsw9eTcSboj0txhTc8uAUsxODSOXpXgu5tf8Pz1FsiB8ZZzrQ2Km7qP8z@vger.kernel.org
X-Gm-Message-State: AB4q+uGOsLO5gnRTlt0eWxgMy3Npc3XozXviUVR1HUuScU5RqQpla7M0
	lGNHn0Ainht4dMA+IvoawwLEbm8drHfgkWED+RIvfnXLW5hcQjeEazVKtqO3xICmc9sO+Ktfa7C
	eSBYq4gV5O++aQGamiOHgqe85nkTHdeA=
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9562cca570bmr1579736485a.56.1798109236017; Thu, 24 Dec 2026
 02:47:16 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224034938.2193023-1-ruanjinjie@huawei.com>
In-Reply-To: <20261224034938.2193023-1-ruanjinjie@huawei.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 18:47:03 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yrxvZm932S3pHGQ5nc+DbS_iQeDG+8e-PQMacanTFjCA@mail.gmail.com>
X-Gm-Features: Aa3M54rGAI6eP5kNOe5wGAo63wwLumMAhxwI9cJiUcO0gW1ZeKKhGqASMxeNWpo
Message-ID: <CAGsJ_4yrxvZm932S3pHGQ5nc+DbS_iQeDG+8e-PQMacanTFjCA@mail.gmail.com>
Subject: Re: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a
 NULL memcg
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, muchun.song@linux.dev, harry@kernel.org, 
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	cgroups@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 11:49=E2=80=AFAM Jinjie Ruan <ruanjinjie@huawei.com=
> wrote:
>
> can_reclaim_anon_pages() duplicates the swap-space check for memcg and
> global reclaim, branching on whether the memcg pointer is NULL only to
> pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().
>
> Make mem_cgroup_get_nr_swap_pages() return the global swap space when
> passed a NULL memcg, and drop the branch. Callers like get_swappiness()
> and workingset_refault() already pass a memcg that may be NULL when
> memcg accounting is disabled, so this also makes that contract explicit.
>
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
