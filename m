Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352403;
	b=t826b8wtnJJ+eTHCb4XtyizFrABBcPqCh/u3EJaBBPdBEUYvKuMtKbXzG3Tu8aTeBIQI
	 CUJcp/MryXqKFLXdomnIZMM+rb3rv/DGxEQD65Fl6eNA+bhhXl2akD8CA0RsLKNpowqrM
	 9RLEferZv0RRyBkYVCsMM610ZSfIiu0dlAwLj2ig9NC3QHoGwoLeFisSGyO4avKSi8cLs
	 P+9mPL75E0N1kIj3rtiqmeZuQPHkxBFmQitReiveNAx9Xcf2C61FcTS2dUGEfi53kwRma
	 KRsReDAf8ww0iNXTHFOHDrLOJrxfjaoJwAcmK9p7fC18kxMJOsPMNJWm9U+eGbxwoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352403;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ABuLmkjKD2Rukccnsn/NeuHSUjr+9Gz3RWqeXIzXZ3E=;
	b=NJs+OTbnj6S9UCQ2mZjKv7EO+AhOfzIkRLePxngo4FzAtT7OEqHv2VqVSE5g5l2FmTwE
	 TN563g+S9tq0SeBdxUAr+YaJ9MF1q97ROwINlYBEC2CuCoqS1yLzTapOWiJp/aKsmFgUf
	 DVeONRmRyL7P06ikX0PWwlxbxzHDWxmJlOmyRJf2bWYfROVUQAjY+kvKR5qBoBG19SLDD
	 2QWD76T+SY+E+My3auONgOO6t8/CHafKpaeezb0htDyHKSLEf0B7iCqS8WlscYWZtPtJg
	 wcShgyFSxXXrJ/ESjR7/RoJbaqTY2QkHmz2UpHWo8E14OiR6gPuxauZJdgEEt6QMUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6vVChX8;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A8A606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 02:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6vVChX8
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cZ9icYB7v070N1nmfMpSItEkdow+Wl16uSZF/U8v+f8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796352400; v=1; x=1796957200;
 b=c6vVChX81R6+9EOmJ0B/3jjbbQiTB1rQNpn7o/TatRWEzggjlIO9epUdeaNRObtn4vGrfbQg
 GhNTTwtycvuv7XSnPdt7EDcBL6muqu2jBv+gMdy7deZdGSAbcmwYK5aqpMbm5ELNz1Jp26vXNKt
 wf+Hcty6VUWFl1EWBJRE4OI0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a49a3887af3df35d;
	Fri, 04 Dec 2026 02:46:40 +0000
X-Mizu-Trace-ID: a49a3887af3df35d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 RESEND] mm/hugetlb_cgroup: prevent use-after-free
 during cgroup offlining
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261106060347.637480-1-4ncienth@gmail.com>
Date: Fri, 4 Dec 2026 10:46:25 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 osalvador@suse.de,
 akpm@linux-foundation.org,
 david@kernel.org,
 tj@kernel.org,
 hongfu.li@linux.dev,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <0E846EB7-13E2-4F99-B1F7-77DAF4ACDCA9@linux.dev>
References: <20261106060347.637480-1-4ncienth@gmail.com>
To: Daehyeon Ko <4ncienth@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 6, 2026, at 14:03, Daehyeon Ko <4ncienth@gmail.com> wrote:
> 
> A normal hugetlb charge obtains the current task's hugetlb cgroup with
> css_tryget(), charges its page counter, and drops the CSS reference before
> the folio is committed under hugetlb_lock.
> 
> The task can be migrated while the allocation is in progress.  If the old
> CSS is then offlined, its final active-folio scan can finish before the
> charge becomes visible.  The allocation can subsequently charge that dying
> CSS and commit its pointer to the folio.  Once the CSS is freed, uncharging
> the folio accesses the freed hugetlb_cgroup, including its page counter and
> per-node usage.
> 
> Keep the reference acquired by the charge until commit or cancellation.  At
> commit time, while holding hugetlb_lock, move an uncommitted charge out of
> each dying CSS to the first live ancestor.  The hierarchical charge already
> includes every ancestor, so moving it only requires canceling each dying
> CSS's local count.
> 
> This orders commit against the offline active-folio scan: either the scan
> runs after commit and reparents the folio, or commit observes the dying CSS
> after the scan and selects a live ancestor.  The retained reference also
> keeps the originally selected hugetlb_cgroup alive through this decision.
> Reservation charges retain their existing CSS lifetime and are not
> reparented.
> 
> On an unmodified v7.3 kernel with a 128-page 2 MiB pool, a
> capability-free uid 1000 allocator racing administrator rmdir reproduced
> KASAN writes to a freed hugetlb_cgroup in three of three boots.  Controller
> disable reproduced the same fault.  With this change, 5,000 rmdir rounds
> with over 1 million successful faults and 2,000 controller-disable rounds
> with over 1.6 million successful faults completed without KASAN, LOCKDEP,
> page-counter, or refcount reports.
> 
> AI-assisted source review was used to identify the race and to help draft
> the reproducer and fix.  The interleaving and the resulting allocation,
> free, and use-after-free stacks were verified with tracefs and KASAN.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daehyeon Ko <4ncienth@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

