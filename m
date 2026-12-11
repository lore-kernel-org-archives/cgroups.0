Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989084;
	b=dcoUw2dEJyfVdhSPm/gncZxTcwT0JV5kyAOLVup2xGhZwiEQtfc7afCsk2hLrlE2QFsV
	 cvuabavfJGe6PDyB6IF0HF1yjtwGAe//eQBUbPGJIzgD+p7T1EukydhIsQ9Ri0rgCrDwG
	 sU+lHoHd9Lsj5Yt+We3z9W0L+aswziXU9EPDwtJevBflXNqOLo1tG+4+J+f5BLT6fZY0K
	 wpeaTl2Hq3KFt6D7WnOeaum3RNyZMdElcPAZvLucPzqbUIMRYjg/dycWgbK8BbWcZsi0N
	 m/3e5xYvDhw5SddrjlmXgBiS4gbuh2OKnKlS1+9C0GhoUKy5kx2KamzNrW15hnwSFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xsr2Y28Q6Dfj5Mz7NOc0DTofbuJdoiaFas9sL/F474s=;
	b=Vurr4l1xww8+9rAwRz86uKrJI6dJ6ne7k7hdwt8CNyGLGRiz+HyaG7FmQ5QyftQ+Tsbm
	 z3pdo9V2QDsiW1TqyPcNMDisZVFPyVcpjckQMtL4RNLdn10apcHVcdGwLaLVTu+zHceMY
	 USCfOIQFh0MSPL8vEKiLx3JbajIdxDVLUOaT9yUaMXkRYztPY57aGJ1q2ECgBfuTTO5J7
	 QNA7W1Jp8nFh1nU/zzcuP9XaI0dzAR5bnGJbNpBXXWMsnkqCbjm1KRR3pUp/15ZaYZX5b
	 RtND9XqH4gh+07IZmLuIkkLCbu/i40JYO5osnRn6KbvvZZw8ETgwvdl4A5CL/FC/CgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiG1CgiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBDC606A31A;
	Fri, 11 Dec 2026 11:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiG1CgiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F3E1F0093B;
	Fri, 11 Dec 2026 11:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989084;
	bh=xsr2Y28Q6Dfj5Mz7NOc0DTofbuJdoiaFas9sL/F474s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fiG1CgiSAfxPiK4t4gGTA4OL0eNbB8cAG8NJzE3+TuSD2M67gfwN2Yqf3Zvjputa3
	 1IiwiwYpHexWGBSDAz2++n4e8QLRa66Q2WI8v9imwCMsVz5vGfN2EtBG8oe3xo/4rn
	 m0rLuidVDSumCa82kXAZ1ZW2wCXhShwKJ4tbUV3qDsSo0eLAOoofhzZZ9GJvZjq+HI
	 4raL5d/hww8LwdmhWdyg6fFsHTJg3AU7KcPOYAPP9kD/8s/Zan9Zz7WwGzDpDSVzoi
	 sN36ZtQDCBFvOa7qX37tdM57uOrsibsptoPMhB07YqOU4/g/z/PmzWUBQY1OsnC/DO
	 3xuNNb9t09Lrg==
Date: Fri, 11 Dec 2026 11:38:02 +0000
From: Harry Yoo <harry@kernel.org>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axvdj66BllYDr3B7@minisforum>
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
 <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>

Thanks for all the reviews Qi, Barry, Baolin, Baoquan, Chris, Kairui.
Really appreciated. You are amazing.

On Wed, Dec 09, 2026 at 05:59:32AM +0800, Barry Song wrote:
> It seems to me that this patch addresses two distinct issues.

Haha, yeah. I only noticed one of them initially and then sashiko
pointed out the other one :)

> Calling lru_gen_reparent_memcg() in memcontrol.c addresses yet
> another issue with the monster that is MGLRU runtime switching,

Indeed MGLRU runtime switching is a rough edge and has caused a couple
of problems :'( ideally we should really drop it or at least change it
to boot-time knob.

> Ideally, these could be split into two separate patches, though
> I don't feel strongly about it since both fixes address similar
> accounting issues.

They are two different issues but as both of them are caused by the same
commit fixing them in one patch made some sense to me :)

> Also, reading through this code has completely drained me.
> These corner cases are real brain-burners.
> There goes my energy budget for the day. :-)

Hope you have some good rest and recover energy!

> Reviewed-by: Barry Song <baohua@kernel.org>

Thank you all again, have a nice day! :-)

-- 
Cheers,
Harry / Hyeonggon
