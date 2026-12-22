Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931985;
	b=5oRwunaDL5H93xt7gYJdm9KLPQebTVlIcVt7ndYdtgnAzvBf1Kokf61vFw1N9pXXID9/
	 gI8F9ZyjX0FXML+lYxX+5uAu7J3zOaEflh+60TGSEBCrNy8YW8wWVnDiFQuOV/BV1uUnJ
	 QF/0U4zEptKvS/l25Kn8CY0GpRF6V7Z+YnL0ksfRkwE7FnaKwMs2/5ZysX8Njcba+ZQpT
	 NZyq7/PsbpTYNci5tySfKSCoNul6obtlCaNbsBHMUvaFnpv5mQyN026InbcfjBktt2hiQ
	 edLMJbafDrZ89YYqC668atVcaopz1CEaoTIDqZjgDSg8zC8B5tLclbSavolQwlqpBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CtApnFRpimgUVIHJFpDcpB9I41x74aRYanGzV5F27jQ=;
	b=SA2tjmQnF7CAHq0opZs86uLDwJu1QoYk6vS+c1pyHja42K/tmvBGu+CVwse3L58dlTfh
	 77ELxgJdk2vYLUUxQkgc+WtiKOYihOGpHurmVHkzbSfMxrIQue/8oHuE359QK6MMQzjCj
	 tSNoImShj05rYx9VNGZ4AqxTbiqxA8bTs5qC4UGwOCC6/x+eT+G30a6XIJ9LmM/BM1wtc
	 /8oUqe+bNTP76+FDH6KOS5kOXRDQWtltsMgfqM4TkGpAPaF3E4Ff/OSH1Bs1v0VeYJSvj
	 XrycALdidRPxvsJD3YnLr2WRsDBg/7kzC4ugmFDSbZQ3MnBGE+uO9nK9Nk5F+kGvW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlIvTbfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F40606A33B;
	Tue, 22 Dec 2026 09:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlIvTbfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90DC1F000D9;
	Tue, 22 Dec 2026 09:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931984;
	bh=CtApnFRpimgUVIHJFpDcpB9I41x74aRYanGzV5F27jQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BlIvTbfOOn9Z+HrqabAAvRaNoe4wvLaMbdyY0ecRU9fnRtQP/vpmvrdw+YfpU2eNt
	 ZvBz96eGGOJWn+ERGGWj92FOEATNf/qFkge4X0oNjvQyNRThxPdYvGdGMVLesc4WkG
	 wH8ZaWHI8tPRhWGYfjL/ET1fG/xF1cSKPU8ePLLwO6eGBCK1iyx0ahiN7aoSQZgvKR
	 xTbtW1+DLFw8jI8J98UcDTF30kcvRMmXiKetLi8/u1tHn09W8y8NOiBHa9vt7r1p8x
	 fJJEoEfAO+zRqrdR9RBNh3r1TeKc63bUH9o9+FbTa+cyy7kHPPQZs7lo+q2p7h/QBf
	 kFrtIg70ZcP9w==
Date: Tue, 22 Dec 2026 10:32:59 +0100
From: Christian Brauner <brauner@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Harry Yoo <harry@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Linus Torvalds <torvalds@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <20261222-entsolidarisierung-unmut-rache-92c665034b30@brauner>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
 <ayaC06NldhdRF9uh@kernel.org>
 <ayf-YkpDE6ri1vdV@chrisdown.name>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayf-YkpDE6ri1vdV@chrisdown.name>

> I ran your pipe pair program (now that's a tongue twister) with one pair in
> a cgroup three levels down and counted calls to page_counter_uncharge() per
> million write()s:
> 
>                                     mainline  with my series
>     writer and reader unpinned        320209            3648
>     writer and reader on one CPU      883026               6

Oh that looks very nice. Thanks for working on this.
