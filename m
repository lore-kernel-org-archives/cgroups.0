Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.45.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003639;
	b=jhLJP9cCWkq14wXFUBtGyxFVwEXtYxdxFRAl268QOg2iBUm6ixBPzF83nOP5+66iI7bb
	 u4QoNE+00gviZtDoG3NsJxFug9l8pPypb8tyGJe0mvjMzH2/OqiDeJt1ciLBrnNA7qKd8
	 3E/HNPVp/P+rLetwMLpcZUXZHWTetMie/9y2dZ82sG4ZMJELSk8sID0hCP8x4d5p9vY7m
	 4A3/9L4rQEj/RTdHpmJp6q1LQ7E3PBVo4/p5zxIlFSLFdS0QiGljELC94+gSpJbC49ztm
	 UEd9+/w8C4PsWBeGsGj+QyXhlbkqJ0ZgpyBuex//8cAXoB5PTl+PTGAyDyeW/2RNlbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzma+LlWDwPUXn6B0+LzO6Mr2YZxqdwQ/EqvqBcLJSY=;
	b=GkXGpIW9MbiL7CMjzTfN8ESMzIP+3Wd026rxMIDidNRb4+aq5LbvqQ4Bjl5V0Zbb4Po/
	 IGVcgG5J5cdtqn/oh5o71PCQ4LKQD1thFJJx2nnJGb+Vx5m+5wZuvH1tzn4v5nFkr7jpM
	 nCkM9DUW1bhLSRzKrG/vVMOqCr8NdOpNel5ZwpHeja5uLhHvTSNmrt5HQuiO4MkMOW9W5
	 RnpIgqvHlsn9UlZ9gft0XFLX6VBFfUZ61MTrVFudZYjS6gPreWo/7RSe4uOXhnOQyhEMf
	 /FMBXtxcMF3ROn06DeI7MVEHOCi+luBX/l1BOS7JFUYjcapaM+N6lOtOAYXMjkQIi0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hitachi.com;
	spf=pass smtp.mailfrom=hitachi.com;
	dkim=pass header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=O22K8afv;
	arc=none smtp.remote-ip=139.138.45.249
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [139.138.45.249])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0AD606A327
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 01:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0AD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hitachi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitachi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=O22K8afv
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003638;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jhqXCgT54JsDaOf14qZLPxHhwA7wc7RmfbcfV0ocBAM=;
  b=O22K8afvwgSRj5l8GhkD1nOiPk+mt0Z+v28bx6Rk316gocKk+xOsgDvN
   oNGWHhnAaYOUqLzU8V4rLCLbTAaYYlqechDoS8l67iCthu93guKZ4g5dV
   0pcMlBFqG9aRsVjOYHFTP9bbNm7uqjtWAs449MDXF/kZPazzcRH/plMyb
   w=;
X-CSE-ConnectionGUID: lowjWkh8T1GDtKZ4u7/TrA==
X-CSE-MsgGUID: gbpJiolzQmGwTtibFlSq9A==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="595222600"
Received: from unknown (HELO mlsv2.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:50 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv2.hitachi.co.jp (Postfix) with ESMTP id 7E010405169;
	Mon, 30 Nov 2026 10:53:49 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaTxHHCl9Y0LXqaTxFT4C; Mon, 30 Nov 2026 10:53:49 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Harry Yoo <harry@kernel.org>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:15 +0900
Message-Id: <20261130021515.2135441-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125151934.-RufHHEw@linutronix.de>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation> <20261125151934.-RufHHEw@linutronix.de>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sebastian,

> This breaks PREEMPT_RT and is nonsense. this_cpu_ptr() should not create
> any warning here and if it is then something else is broken.

Sorry, my changelog was misleading. There is no warning. The problem is
a race on the per-CPU stock that corrupts the memcg counters.

> There is no need to disable preemption here, this is invoked from a
> per-CPU worker.

On v4.4-rt it is also called directly, from drain_all_stock() for the
local CPU:

	curcpu = get_cpu_light();
	for_each_online_cpu(cpu) {
		...
			if (cpu == curcpu)
				drain_local_stock(&stock->work);

This runs in the task that hit the limit in try_charge(). Since
6026be2f750c only get_cpu_light() is held, which does not disable
preemption (on our !SMP board it is just barrier()). The per-CPU worker
is pinned but preemptible too.

So drain_stock() can be preempted while another task on the same CPU
uses the stock through consume_stock() or refill_stock(). drain_stock()
reads stock->nr_pages separately for the memory and memsw uncharges and
clears nr_pages and cached in separate steps, so the counters drift
apart and the stock can be left as {NULL, N}. On our 4.4.62-rt73 based
kernel that ends in a NULL pointer oops in
page_counter_uncharge() called from drain_stock(), on every charge until
a reboot. On v4.4.302-cip115-rt63 our reproducer shows the drift within
an hour; with the patch, it shows none.

As for RT: refill_stock() already calls drain_stock() with preemption
disabled since 8f3f54d23507, page_counter_uncharge() is lockless and
css_put*() releases through swork. With CONFIG_DEBUG_ATOMIC_SLEEP=y and
CONFIG_DEBUG_PREEMPT=y I saw no splats. Is there a sleeping lock on this
path that I am missing?

I will send a v2 with a changelog that explains the race and a Fixes:
tag. If you prefer a local lock covering all the stock users, I can do
that instead.

Thanks,
Takuo
