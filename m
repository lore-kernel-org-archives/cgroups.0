Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410730;
	b=iWcOq6bkzaFFzGvK+HRUka7tOg6N+ouJTJ897dl9tR22u/ZgJIa0FLNRVsJumVDt8yrL
	 Qp30ej6ZvIHyXckGjeOI3LopkbGihvN9/HueppvC0wuSGGy/UIL/iiJ7IEFMLrbLf3YJJ
	 3IVBZy+9pwIjyf4wp0u8sq/GZ+FtAmAmJpsh3tW5qCKUQRkzAbUGD+KXRqJwdahu/kaXS
	 XazbefNtVF6hIVLyR0CokN2YawcW7fdgFQ0wd/Qf9wK/b2jfykJm/b2gBxdKB5C3pHs6d
	 +pzqH03heFBuczcfA6bjaRSJD4YbxeFBfl8jIXRb2njIMhPAfJKAgg20yL0CIZqCRXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
	b=CL3/+D1RvVmyaMZy3LIQdvC5ovWRplHYrds46XzTW6EbSmiQsY+YFKbW2xH0Kpvhhlho
	 o1peCYARqWuOqoLpqDNdm1EiPkhrCqB3ak6e9jQwfL6aO9hthBRkMH+R/vSFLyfcxajJu
	 jih53cxQ/ihh1MU0J3xY5CvXr/X4zN0e+DKjZR9Qqj6UhmOyoc0WGASSvTLSZp4YPMcNM
	 qzto6ImhSUrGj4p2I2WMBBPRVA3+U8we1PEZbdmqisIL6dnGIIm1P2V9pp+sUiKk3C1Ta
	 dJq2gG+AF2WfqSGv97pI+0Qsb6b/AmrThggjqRZPcUQWIw/d8gtKScKQbP6ZjLOE3/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHu4RX15;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3203A606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3203A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHu4RX15
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so682053f8f.0
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 10:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410729; cv=none;
        d=google.com; s=arc-20260327;
        b=D2mT3JJu/3DcQeKwXaSCGW0cc8jwvJvL49/9d/lvRPmTP2/eeQAWApXizj8sNmRu4g
         BZf2yh6WIbHmsI9QVDKtXT05wPqNHZvQ2GMJtd5UXc8mmcfDZJpzW2zEAFIEc27A8ms7
         Df0ZftZGRbCiazKmVb60CJLNOAdeCJicwK8NK/9mrJ6yWexwlHRxp3ilhtNubruluHmz
         iEmnZ2omFsb4d13S2qWortGUtuLM22ByS9z9xSXcCTNmuNDTqaC47yIZfD+UbvDK+5Oq
         wWxqmCylD1n4X4Aps05qTC8ONeySv++lSMLa7tgJPLoryEM4DgKYlEcdqT5QRueCsVVT
         V5Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        fh=HHwiwxencsalyXXK2oyYKbGeAE6oSOTPI4c4FlKtOVM=;
        b=XPXUzHq0jXazWjR5tTpLBPW6kS6om72EilE9bXawCx19rTeEC57xvcIHtZxNLLFOSg
         rdilulcNpkOzhrNVxRVXKrnzQz+yii97AzgZ12Ob32dZDScR1lmf34UPLWqllpyYthZa
         AZ0M/B2oHNC90tgdlhDGQSUBSCwvkA8NL/drOw56A05hIctxhoDcuVjnbYoaDyMjsMy6
         ZEHBn3EbjN8K8ENcgtJjqBwuSqVTyxcpRN0as+il8e+fCA/IlhTNG/87vP0NMLsvcxUd
         Y6/N1v62svLx2PA5KSTO0sJonqkGuwGtU4dFAZp3sVqSw1ySHkT9Rjy6j/Q1FbtivW7i
         j8NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410729; x=1797015529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=UHu4RX15s6wmBPcKMzv9PVQBnFtY53BToOdGGGQPSyPzBHJ5lKN+1e+CTfJUICTKh9
         c+m3wVBxpgYyz8ykNzO2Hnwo76HyigiGMJRJJodR2YzIG3FIv1pBFydEAXfcgNrfXfRZ
         i7P/+gCs+Nl7dbeshl+6TxV4ltC3RQ/8t/1LSSm8qrly0EXu7NxME3BjzHdBdoS0jY/o
         8SZPAjCCEhCocQBRPIUXYxBfjs3cXdCGa+znzM7HoYHYf6J6UDnssRvaJJcJ2hcRi1lf
         wJXZPeBztJVdbs1mFQS25p3ub1HPXeaHbLBS/UyDOaqR/WH2Sc1vnjUvdynM1pH+Xb2J
         m5fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410729; x=1797015529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=lCYjaJcw+u8Yt+CSgYZwJpY+c4iHBEksdJspCxUo8rtoSsQw6qI2zNMU9bPF1c7gP9
         RvDzPSc7HPsCKkQRIFkTmvZKmAyBtK133qJDKbrbrBPfEBpDmpt1Td6vdGxZFwc+nzdb
         Ep1RbpVxZ3FLNwoYrTTn3xGI9Ukv621VRHq5dw/mMfHC9rVR65QJRizf0YJH7K4rYIgF
         feaBZt8wCGR8HV1ifeb+uUjP27T+pPi0Y8n+FM5sIKpRD664cvB+SeR/mgvgj7FKFvVn
         cO2xN0rExZWDPjIoGAHSNlDZRCjU0eJJ/dN15Q3dmTt6WSQ6ym5dNoc2/YUVUsRw/KFc
         Sm6A==
X-Forwarded-Encrypted: i=1; AL+hErG8YU9YRJb/FO+QK8Fd4tf9JCJI15kaCH1iZblsDWJEr7q99IYxj9jOtYQHd6f/qxr257gGRT4e@vger.kernel.org
X-Gm-Message-State: APuU4Z+FFqlGN42EExKqfdyWRaM3XlnXASQ158oafbG0EB7E0lkmR9m+
	VnA1rivjfdyyJJSZ9q6X8sBy3352yLZ/0stcAZn7fMFg0tyeURqKgdbP+f5jlWWAKqdXEByMsMd
	zOHLkQ2wHjY3lnjrJ2wrN2zvxpJXWMsg=
X-Gm-Gg: AZFdTZdZplwc+fYSO9BrFSaJMumzAU5eWTw+Gf041YHX5qYdWrd4lZ7cQko5EY+vETT
	U9npY2ygb0yw/vhu9HPMmy5tlZssxKWQmYK5wV6xsskwsOf70xuq4dRlC6Cxi573z0zp1cu5wXP
	3JJZxqGSLQTISG0FPq2zDupNPUwopuh1BBwgNKP/8QEnWWBsbzMbnPLinWnJZ91qQSTymucFrqX
	KG+wYl2CGH0fnaz1KZk8EXU/i+5h0dZt3AkkkUmd/gV52u9LYmxyE/C5rS4mUiV3DT4eVgmrFzL
	3GsTlm7Ydeiop6IEBeoGl8QaxuT29GwmqkoUgnO9h7CIrclTtzuwemPdFSWQX8RfMbbU/1m8Cs2
	w10J29jf1TjYw1BD3mYz9mfJC2Ym6pzJKBGhbZCLV+h1P2fj0cYEWhJGymcdAv9y9ubnc+J2wRK
	4G/QSk40guf+aA7R62gN5kR65yORZ3aqeXqgHjehboh18MevxO53KsvVVAWVgBXtl+SJeWgQ==
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bbeb8eb2a0mr40824925e9.26.1796410728634; Fri, 04 Dec 2026
 10:58:48 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com> <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
In-Reply-To: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:58:36 -0700
X-Gm-Features: Aa3M54qfCr_sJpgpZG_YqrITQ0MLcPnEwAMj3KwKmEMtpiOefzieuqkWlWrkZmg
Message-ID: <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
>
> First of all, I want to apologize for the spamming created by the
> repeated event invite. Bad idea. Never again.
>
> For tomorrow's discussion agenda:
>
> Chris & Kairui: SEE principle:
> 1) Simple: Keep things as simple as possible
> 2) Enablement: Enable and serve more real-world use cases.
> 3) Efficient: If everything else is equal, faster execution and lower
> memory usage are better.

Hi folks, thanks for showing up yesterday, and thanks Chris for hosting.

Regarding our resolution yesterday to come up with a list of core
usecases and feature - I'll reach out to Baoquan to see if we can
build a consensus on the core set of features first, or at least the
non-controversial ones :)

I think my earlier proposal (the phase I stuff, which contains no
design or implementation enforcement) is a good starting point for a
core list of feature:

>     - Decoupled zswap: Let zswap operate without reserving disk swap
> for every virtual entry.

(or decoupled backend, more generally).

>     - Physical backing and writeback: Keep disk swap available as a
> backend, including when zswap cannot store a page or an entry needs
> writeback.
>     - Charging: Retain memsw charging for virtual entries; keep
> virtual-slot usage out of memory.swap.max. Actual physical swap usage
> keeps its resource charging.
>     - Usage counter: Expose vswap usage so users can monitor
> virtual-space consumption separately from physical swap usage.
> Essentially this gives you a method to estimate the logical footprint
> (memory.current - swapcached + vswap).
