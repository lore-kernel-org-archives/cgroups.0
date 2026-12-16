Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379231;
	b=OXWgs0RwMQgyeiZCf9YFbOI0Bk4cMl204ZP3Y3e9RXiF5ytAaHeNmq7wCReX2vuzmAwQ
	 op6JgOJ8dWB8SdVP86ofPR+r0wGmqR+c2lNDshGejNNGCS0y8WTJkkeYtMisXmORqsrke
	 fXIuk+QOFiDL5uPZShdXs7pQruQAot4boWvI/ltCkBNgPXENetIgB1Oc9T3k/0mAkcxg3
	 GSBhWhITu/1C/qoDVnXVMsWG9AX+4UwWVrmdY3R9Q1ji40IoQLT5vd0Mgk47L8NDuKP+Z
	 q6EihMxvouBwkd5kDqcsqvGmOdxAAZQaXgdLdltNFdlfn9V0Wt8PpqBGVmTIvVOsVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379231;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VV7bdMvLqrOsehYTD5iW8LvoI+GVWpfTaWNBh07dFFU=;
	b=N/CfW9cmDkyoNjLOPIwdZ1sVBiYevD6kT47w789NkMtldYbyQPu6L2kzHgc+XUwFUNv7
	 uFRP2seyOgYdDtk69YkeoCeccVzmbhBvD4ebBNm9NFwCNcH517xPzd8ddPmq/GjBuUbTw
	 rlovxpmg2aJTnGNhKSZVOlbBNACAAEW8gdjuqxPx4ZlVa4WVnT1MmYbkV9E0nN3JHoLxP
	 UxmT1kfSs3L9VGpNY0veF+uGBUT1djRiC96z3YY2cxL5jUMKN4PDN8zNpMnJB8BBGwKMj
	 fYOCLv1NYcd+O4uC7W95u/bB7qzyGcLNG4RNlD25Eaji4+UFgojVbM2turvbT3nTXcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mbXRvais;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63CC606A31D;
	Wed, 16 Dec 2026 00:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mbXRvais
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A5D1F00936;
	Wed, 16 Dec 2026 00:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797379231;
	bh=VV7bdMvLqrOsehYTD5iW8LvoI+GVWpfTaWNBh07dFFU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mbXRvaistLH//QrF8XJKT0Q2DB5ccURIP4jtcewbVMNfDESpYIZGgVN3r7XgEkmt2
	 Dt63OhlSfKPCjloSCBtVyg6VgvzgH4yHNipQ39pHCFD1BB8W/BoOTOPKi3zo5W/MIO
	 sLHGHUEVCrUNZVhZJVUY7McaWX2FEzwNXFZ7hpz4=
Date: Tue, 15 Dec 2026 16:00:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>, Ridong Chen <ridong.chen@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Dave Chinner <david@fromorbit.com>, David
 Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo
 Stoakes <ljs@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Muchun Song <muchun.song@linux.dev>,
 Kairui Song <kasong@tencent.com>, Axel Rasmussen
 <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
 <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>, "open list:BPF [MISC]:Keyword:(?:b|_)bpf(?:b|_)"
 <bpf@vger.kernel.org>, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH v7 7/7] mm/mglru: add tracepoint for aging
Message-Id: <20261215160029.d50f620308ca5e3dc4e14ede@linux-foundation.org>
In-Reply-To: <CAGsJ_4zVwLMRKOOGycVfnGEjxwy3wO8azyWD4YX6+d7DpAypzQ@mail.gmail.com>
References: <20261104130817.849089-1-ridong.chen@linux.dev>
	<20261104130817.849089-8-ridong.chen@linux.dev>
	<CAGsJ_4y_Ay0mYO3ic72oepjtW6KYf2sKRXEHb3Ff8uwKrOJZjQ@mail.gmail.com>
	<4f830c30-f99c-4f75-851b-1a3f6d1342b1@linux.dev>
	<auvisj8NeTJ8FunG@MiWiFi-R3L-srv>
	<CAGsJ_4zVwLMRKOOGycVfnGEjxwy3wO8azyWD4YX6+d7DpAypzQ@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 5 Nov 2026 11:33:50 +0800 Barry Song <baohua@kernel.org> wrote:

> > > Updating it would be fine with me, but I'd slightly prefer the current
> > > output, to keep it consistent with the debugfs lru_gen_full file. It
> > > also prints a fixed window of MAX_NR_GENS generations from the oldest
> > > to the newest, marking the ones below min_seq with 'x'. The event
> > > reports anon_min_seq and file_min_seq in place of the 'x', so the
> > > generations that don't exist can still be told apart, and they always
> > > read 0. Keeping the same window and order makes it easy to compare the
> > > event with debugfs, e.g. when looking at both while debugging.
> > >
> > > That said, if others such as Baolin, Baoquan or Kairui also prefer
> > > printing only the existing generations from the youngest to the
> > > oldest, I'm happy to send another version with that change.
> >
> > I like oldest -> youngest a little better because when I am thinking
> > about MGLRU logic in my mind, I would put min_seq in the left, max_seq
> > in the right, then wrap around from right to left.
> >
> 
> OK. We have both left-handed and right-handed people
> in the world. Somehow, I feel like a right-handed person
> trying to write with my left hand when reading from
> oldest to youngest. But I'm perfectly fine with that!
> 
> Thanks for sharing your thoughts, Ridong and Baoquan!

I don't bekieve anything came of this.  Someone please send a hotfix
against 7.5-rcX in January if we want to alter this presentation in
7.5.
