Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632828;
	b=g73BQiX71u9HDIQziK4GosyHQjhCRTxc8Q70wHTtB2KasLVXrXORWC5MD8iwsV3Q8tLN
	 1zuElEsSBSFmE1Qc1DwgSlOSdpb5/K3pixmkDWSA/mjiX3ntNIaCDxe8xZVc4RWyBt9DQ
	 uHF/y7Sfh5X4k0rpR/oDqXIYsN31/zG9UEf4mGs2rPUt412nLQ0CivDNFIBR5EZxrAWit
	 4A1KbdbqttIdkvG9tDL2HFRVqS0iIC2BYKy/4eravpWLyTS/JySXLXtnVIJNDZbj+TlAc
	 AVRsXzkP1znj6RQ0yDpgUNbQQzT+/kbx3pmuML3+nR5RnABvoygwfimTGeAeV8w4r7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632828;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xm8W15OY1nthlHVVIkiqI3lsdl8XTYrxCaxy9WVGqcc=;
	b=rkgDlhpJhL3z+h7VmQ0CaAQI6085ZCuda87jgyU1FnjDZH9ukpJpzJUZOd2KibCo+Q07
	 tebAtA6zW73n6vHXO2C+fDzxr45NEilD72IE5xAqjEhCQUI4cMh3bKuwbJudRccm6OiRc
	 pkb4KxLqrHkJQ0rRbhVuyGqkQE+FB8RZiaD65xbn9hlcgU8SuJe01Hv+2wdKsUJ+flVx+
	 0o77wqwydVBsDDCi68kZIduqKmUAtwmiXKQ211JZC+D3WrVjPEhNfbeiB4mhvlld3CqRp
	 rr5nFxGNshM0HLRsH02pfQ/fs4vTYC9D5aD+8NHo9HJeiShnsxmgliOq7w2dVPaxCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YjOz1CaB;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49490606A32E
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 22:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49490606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YjOz1CaB
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iFiFjc+JiHbm/3Ml4jA0TklfYEQ6mrf7QwNXKgTJVYU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797632825; v=1; x=1798237625;
 b=YjOz1CaB259IZTSHVOzKgU/ezbHRl183M8WfjW3VaJj7+F4lk/r/ASjdoPjl4MhCL3bH+IjM
 h6LZ5rzGqa6FUIap+boyDlTT2xLgalr5wXIUpRkG7znGETSAR3N9rkS6S8UuIn2gKfnR4h8UxLU
 D1qmOAIdrav9CntzX6YwCk9A=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19cd62033cc98699;
	Fri, 18 Dec 2026 22:27:05 +0000
X-Mizu-Trace-ID: 19cd62033cc98699
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:27:00 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, slava@dubeyko.com, 
	sdimitropoulos@coreweave.com, bly@coreweave.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Kendall Clark <k@pentad.ai>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling
 on them
Message-ID: <ayWy1VwicI2CWpl_@linux.dev>
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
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
In-Reply-To: <20261218220842.97513-1-vdubeyko@coreweave.com>

+Kendall

On Fri, Dec 18, 2026 at 02:08:42PM -0800, Viacheslav Dubeyko wrote:
> Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
> mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
> writeback counts as of the last periodic rstat flush:
> mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
> which runs every two seconds, is a full period late. That commit
> accepted that "the dirty throttling might be decided on stale memcg
> stats".
> 
> The stale stats can stall a writer for up to two seconds. A task
> dirtying pages quickly in a memcg overshoots the memcg domain's limit,
> because it runs free on the old counts. If the periodic flush lands at
> that peak, the domain reads above its hard limit until the next flush,
> even after writeback has cleaned the pages. task_ratelimit is then zero,
> and the task sleeps max_pause at a time, making almost no progress.
> 
> Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
> memcg (cgroup writeback in effect):
> 
>   systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
>     fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
>         --ioengine=psync --end_fsync=1
> 
> 1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
> balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
> limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
> while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
> task_ratelimit=0 and pause=4.
> 
> Before the first sleep on the memcg domain in a balance_dirty_pages()
> call, flush the memcg's stats and evaluate the limits again. The free
> run and the short-pause paths, which are what that commit made cheap,
> keep the ratelimited read. mem_cgroup_flush_stats() also skips the
> flush unless enough updates are pending, so a task that really is over
> its memcg's limit pays at most one cheap flush per call before sleeping.
> 
> Results with the reproducer above. In 20 single-writer runs, before
> the fix one run stalled for two seconds (0.94 GB/s); the others ran at
> 8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
> 200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
> really over its limit; the others ran at 9.5-13.5 GB/s.
> 
> Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
> seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
> median [min-max]:
> 
>   before  237K [214K-284K] IOPS
>   after   363K [350K-390K] IOPS
> 
> Flushing whenever the memcg domain was over its free run ceiling, before
> deciding whether to sleep, also removed the stalls. But it cost about 4%
> in the single-writer case, so the flush is limited to the sleeping path.

This makes more sense then to always flush.

> 
> Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
> Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: cgroups@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: linux-fsdevel@vger.kernel.org

Kendall, can you please test this patch.

The patch looks good to me.

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
