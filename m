Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631215;
	b=0LlbO3jxDi/7Ec2e36RCxTRaguNxWlcKjex66Ki8//Rd6zGCp2YllOwz9th+fvZ+kpVO
	 IJ72rCNwJWidldZYzl9872Ja0h0/ndDvm+h4jtuOm5y8zBbTzDVxUWNuWYqQZf0vwnKxQ
	 gerXvwO+2IBpw60Lr9wAjim28Fu3+pih8+VL8FpkicwhOzleto4Isj9El5qB0gb5MFNtQ
	 /6GrjF9mVAeiY0NnaTGv53PxwRueDBNN8TNYtMnOw3j7PoSEa+LL3pw4Q0tpC3q9RGfrm
	 96m9DTq6IksLfspS6zGOLRaa6pmsWOx9V+Y7+pfgczPjcTIEkqP4K3ejreTN+znV6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631215;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqpk/mzLpDd6JPQ5+p+pq6oN87bBKKJkiORnxEh4lV0=;
	b=KzkREc51fFWoNDwaV+6fIA7m0SCm+D10JkX7fyNW61FedSWRHyh/TSF3L7/VzPCUMAhd
	 MfziMjeFbcHUSmMOOebfpwdekdzsLEUIb0GIlCSCHlr0BStDGs7Rf9rny5npbPOa5SvYb
	 Sa3KQeHJ7ve6xA5lihy/wcFleIlhZFt9QrkGBHwjQwvWH78HJXAQszemt60O0revGDanu
	 WFp6iIlK7UGer0RS73Xg0tUB7GLCEsn8Fq64uAIBMsvfTfmjLXtWuxCezOX8qsrRFj+jW
	 IZz0dPs23XSWZoNxpuG5YsRIcp/U+edu8PV1q9/0K8Z1/3RzXXewoYWxTCp6xn23MlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUEDFWTI;
	arc=none smtp.remote-ip=95.215.58.98
Received: from mta1.migadu.com (out-98.mta1.migadu.com [95.215.58.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC78606A33C
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 22:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC78606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUEDFWTI
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3QgXrBfdm6mxhNB/YJFCxGhOw+uCEeibYJw1e5K1oek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631212; v=1; x=1798236012;
 b=JUEDFWTIk18eZgxyJW/yh/LmkNe92BGULLbu3ZRjeaewD7D+Mxr3TUxJ59KrYPGOqZOEQ6D2
 /tdB4iQoBAu4uPPPbDZmiRLVD/dPZG//9gwkjBG9CDel8iF+IAU6e4GAnjTNcd59sisVUoNCOE9
 pF7FM5hfN9TvR6Hn1etn1Z7Q=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c52fc4992cc7439;
	Fri, 18 Dec 2026 22:00:08 +0000
X-Mizu-Trace-ID: 2c52fc4992cc7439
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:00:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ayWsz7ZLXFtQz3vN@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-2-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-2-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:30AM -1000, Tejun Heo wrote:
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
> 
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
> 
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
> 
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
> 
> v2: Use get_pid_task() in signal_get_leader() (Oleg).
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
