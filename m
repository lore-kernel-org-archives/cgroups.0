Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918650;
	b=JZjT8r4xC7to+DdWFA0u88DZiKcNdfedhgwMAEQFV4zdhY6BxATkO3QFF9Mw3fq1ZFK6
	 Iv3JhSQMpIA8tKkrm1/bKY69nJTAybk6rAz0Epf3lrjW3hRrNgwjfwhTLWQvjtiwIy756
	 SBpkkgPjOrtmLvnwQ5nO6hfRD9tEwhVBNriHHkpHD5d/Qe0Zloz5T10OuuI07bN/6PDW4
	 Qfg9nD2IbrAV/Lq4ud0OL+qNR/q6LnaJbGrFlUhWHo6Wn8f4L56APvIACEPfsq28NeBjy
	 3wrSzBQY6+7EiCubevPyuTyTtig9jjg+PMhv6BTpci6vM8VGO21LCD1h6Yx2YjFNF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918650;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vb78fIGOsUVANwfuWqe/MJxjL0xrkoFaYMMTYrmpD/M=;
	b=R1wjGAvbYyQpdzuBU1ar21iplbAWveghUJ9RoIEjp0tieCC+BJFLAnsDOQwvPmeA/jbQ
	 Fp1WWq89qwkdjyL9Q540QMAUPJ+AlXSc/y4sg2aHwBU+nH6T/NHh892FBfj088yaFOHJh
	 Mbka0vlJYHy89qrR6Z4Zy1lY3+w8RAe8aKzhWFVgQH7HCYMmqWkOtlFciCUCJOV2/p2+Y
	 FbUD+V3u+Tlyma96tPEgZ8rP+WvvQrOR4zj2P1k13Ad67f5EcYOBQ4hfcossb/7PFCPW8
	 jju9BjwwZilUEt+horioVI5UA8IOwq24WNoq/MXY+lRmbKd0X7lqhyxS95HpurJ3tiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UjDhrx+a;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD47606A32A
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 02:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD47606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UjDhrx+a
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RDBPuW3F6AMMeAqCBii9pvaWyZqSz9IIrQqguhfkiGc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795918648; v=1; x=1796523448;
 b=UjDhrx+aD9cvSchfXjO9EzhcjW7aICmBBdfH+VCwKt9RVuj/eUkyd+eIu4JZB8IhAqCC+Om4
 R+HLq2AvC2Z1UGSdiX8/5EWW2J+HBoEvhCGj2gWl8qnpolTpBUWc/+LoQLd11vlWvDR7zMWBNc1
 GM0W3ommOt9vaW8Q9XOv0wkc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a90bc613bccfda0b;
	Sun, 29 Nov 2026 02:17:27 +0000
X-Mizu-Trace-ID: a90bc613bccfda0b
X-Migadu-Flow: FLOW_OUT
Message-ID: <82636485-87c2-4753-8060-e8fc01a0a663@linux.dev>
Date: Sun, 29 Nov 2026 10:17:18 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: josef@toxicopanda.com, axboe@kernel.dk, ast@kernel.org,
 cgroups@vger.kernel.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, andrii@kernel.org,
 eddyz87@gmail.com, daniel@iogearbox.net, linux-kselftest@vger.kernel.org,
 cuitao@kylinos.cn, ameryhung@gmail.com, alexei.starovoitov@gmail.com,
 cui.tao@linux.dev
Subject: Re: [RFC PATCH v14 0/4] blk-iocost: BPF struct_ops cost model
To: tj@kernel.org
References: <20261118131029.797007-1-cui.tao@linux.dev>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261118131029.797007-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Tejun,

在 2026/11/18 21:10, Tao Cui 写道:
> This series lets a BPF program take over the cost model of one
> device. The BPF model provides calc_cost() for charged IOs plus two
> transfer coefficients for the completion-time sizing, io.cost.model
> selects between the attached model and the builtin one, and enabling
> and disabling the controller stays with io.cost.qos.
> 
> The builtin model is a linear formula derived from a handful of device
> parameters, and the right formula is device specific. A BPF model can
> be adapted to the device and updated without rebuilding the kernel.
> 
> The series is based on next-20261117.
> 
> Changes since v13:
>  - p1: stop updating attached and attached_link under ioc->lock;
>    rq_qos_mutex already orders all their accessors (review from tj)
>  - p1: name the calc_cost flags enum iocost_calc_flags and rename
>    ioc_model()/model to ioc_bpf_model()/bpf_model so that the
>    builtin model isn't called a NULL model (review from tj)
>  - p1: document why iocost holds its own model reference, the
>    field locking and the merge flag semantics, and reword the
>    commit message to describe guarantees instead of code paths
>    (review from tj)
>  - p1: clear the autop stepping timestamps when a BPF model is
>    attached; without this, the timestamps from before the attach
>    survive until a model=linear switchback and can trigger an
>    immediate profile step on that stale pre-attach evidence
>    (report from sashiko)
>  - p1: align the BPF pricing scope with the builtin model:
>    dataless bios with no flush state and ops other than reads,
>    writes and zone appends cost nothing, completion-time sizing
>    prices reads, writes and zone appends, and a dead owning map no
>    longer reports -EBUSY (report from sashiko)
>  - p3: probe the iocost_ioc_tick tracepoint, unwind the private
>    mount namespace on setup failure, report fopen errors faithfully
>    and fix an inverted posix_memalign() assertion that made the
>    streams test skip its whole IO block (report from sashiko)
>  - p2/p4: document the iocost_ioc_tick fields in the trace header
>    and extend the io.cost.model docs with the dev supply and the
>    -ENODEV attach conditions (report from sashiko)

Just a gentle ping on the v14 series below.

v14 addressed the comments from your v13 review. Since then, the only additional feedback has been a couple of selftest robustness fixes. The only change to p2 after your v13 ACK was an additional function comment, which I'll drop in the next version.

Do you think the next version is ready to be posted as a regular patch series instead of RFC, or would you prefer keeping it as RFC for another round?

Thanks,
Tao
