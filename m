Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869935;
	b=lUZcXDiyxcE9OEhBFH9YjymSxzoqm38cM1EdQNW/sNm1ghbijZtPlBvMxej2bbydx18U
	 slAxh8HDedWOM/630QMWCll2M7DQet0rYQkHZy4Ujomkcd8tWXwDnrKx3SoxSqcFKm6Jl
	 thpYIS/kAo5x5FE7md4lbLe4lphdaCzPVTMOa4scHI1fEpseNDQJV/+9/1vONTyAdSLDk
	 aXZotswmXkt2Yk3jN01nmbDXmPBQeBiYwb/OQ9O7g3hsvAINYpd3b38E8eeOVxZZP47Cd
	 7uIWxR1O8aUzqkm1cE7jKCk3/Z2JI8qk1HnazfziKwrytlWe3y9cEmGi1cCWBDNpJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=C1PYzHoo3G8vlCJid6P45V4SgtcAWrP3TFKZiq163oM=;
	b=j+kWr2iIsNCgQEV7FlrkzlIUY6fRocEUcvRqyXlKPxRQRIZtgkLzmmaA8xVpN1dwAd6E
	 edvSGbzy1f53jHv2wWmICSlojQbBAWswhVGIrAcm0WMgH9dytgCxtl/+e7RtAAEEBduFb
	 vSWYtzJalveRJtzWSN965FxHddeGSkHuKM6/457o2SIF6PdcK56itaQQBrx3qLFW4mzxQ
	 7u4d2AwpD6WUyVgRIfdFP/8mcJyLcVhsupTrjT6odVqKlDJgpKxLHQSK5pLcAMZV2YqBH
	 KrEbo0O7ti9uJEAwTKZ1yZI7WIWr2VKw7PpcWLhvQ4+zxks0Gr01q8vAB7inz3Ygedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqhUatOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159F7606A31A;
	Mon, 21 Dec 2026 16:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqhUatOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877841F000DA;
	Mon, 21 Dec 2026 16:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869934;
	bh=C1PYzHoo3G8vlCJid6P45V4SgtcAWrP3TFKZiq163oM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kqhUatOmEFLnvunsnLCItXghhzPaDPk1W5ZYzNSQ3k6KwR3cNcEUA2kiZ38dNPI0k
	 0uQwnm+XJpQzi2yYiuY9bCjbyYUwESheU352AhQ5TCBUvF7fNCnD4XUx/6ZewroEhV
	 hzDVusfmYdCIaxtyaFsq5KdHeZTAALlBpdmCMVwzzDLre0TN1GKdltJebnl47S7vWG
	 8St7lyfKeCoWAnlbb0iNAYmasrWjxUNZ5PON3HIwusKAKshFlo4rLGYE59DpEWt5+c
	 xbdPVMGqhnvtS/38MdSOwallLeIfiQNGhOQ4S8k9N8bz3DgfGEBrCnIorVEs4AQwGV
	 aEJ/R2y9eaoCw==
Date: Mon, 21 Dec 2026 06:18:53 -1000
From: Tejun Heo <tj@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, davem@davemloft.net,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>, KP Singh <kpsingh@kernel.org>,
	Tao Chen <chen.dylane@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Tobias Klauser <tklauser@distanz.ch>,
	Eyal Birger <eyal.birger@gmail.com>, Rong Tao <rongtao@cestc.cn>,
	Hao Luo <haoluo@google.com>, Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>, Kees Cook <kees@kernel.org>,
	Jeff Xu <jeffxu@chromium.org>, mkoutny@suse.com,
	Jan Hendrik Farr <kernel@jfarr.cc>,
	Christian Brauner <brauner@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Brian Gerst <brgerst@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paul Chaignon <paul.chaignon@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>, Geliang Tang <geliang@kernel.org>,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
Message-ID: <aylRbd4xbhOTaP90@slm.duckdns.org>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
 <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>

Hello, Hui.

On Mon, Dec 21, 2026 at 05:25:16PM +0800, Hui Zhu wrote:
> The next version will cover both points in a workload whose protection
> need changes over time (idle/active phases):
>   - the program beats a static memory.low: a fixed value over-protects the
>     idle phase and starves the siblings, or under-protects the active one;
>   - the program beats a userspace agent: the collection-point decision
>     tracks the changing need faster than out-of-band polling.
> Only the second was measured here; the first is the premise I skipped. I
> will not respin until that workload is in place.

It's not a puzzle. Do you have an actual workload that needs this? If so,
what is it?

Thanks.

-- 
tejun
