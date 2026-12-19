Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642494;
	b=BrjkvOhPtZ//XZpGnUMbOu5yizONxsRek58KqSxJ3rOh7EopzTWv9ORupUOHCwuShDwa
	 ydkJO2MXqK5EX6gXmnIZFidHKnMMkxcDu2wI4EoRSDf3nVS1hnwyonSjpbqvakNKrRQDj
	 D4SIhex7dNTUG86WRlGzRi0sS3V295D5KIY7x3NMZ3xkpCogKzlOrwtK9Uk4bnOYVJFeC
	 jBqyguY04r4jBAOIYABBrtkKWs8ig/pKnHQPmQJ81BDNwhCnsqirp7D7lujjhPi4T0T4I
	 vGN3E0NHJlJEzLpZTQmeihvTPDcSjcSJMooGdZR0gOvxYXMXLXFcFHLQsXBRL2i0w4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
	b=yRe1Lx1/XbQ1qYzVdIwRsZyC2FzWamTJNhI+YrJnk7jXforiGNbrP+OT3LDNFPmPF9KM
	 vJxQ4ZTOnpoGNsfNlaFPbXMiS/+x+4RMkfp66vrMZYaudo3Ynbl9g+lWa3+PDN80RjCyE
	 lkjwCgF8+fb740GJdc2wZG9EFxA4PzSBQxnZswBEfOcYzbiRuRK2FfDAN2eI+lZljvNGu
	 3Aa6iqU9jSfL0FKMIu82EybH74TfKXF1ousU1Utsw2tHQet8BKzp1ZDIiXkTPnmovqBr+
	 XLac1gdn/XHuwmVyoR61DLZNMv0Vtd6mrMczIC5/8k7zPieXRRLfIhjYlbTZ4FrECQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3371E606A32E
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 01:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3371E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86621a2b50bso1621433a34.2
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 17:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642493; cv=none;
        d=google.com; s=arc-20260327;
        b=hxMapImHtuCxnQEBaa/lZqUYyUVuyeey7a/kMHd/cm2FMIov82Fs1JGGWl0hVXpTHH
         eUTgSlNKQdA+DD1gd3Z9JxHzB78CkUK2lfsLaVDYa+qXQlyas/tgDFHhlaXxOpuH6I0/
         UcnVfbif7EFGuoFGRSsqAfydMAIKlQjhEuv0bw4UDSF26bGBEMrErqypAKPmkmQ8OVTs
         22qPReJBR3VVZq6Az2g5vbM0AiqsPZUb/Ey4NoTWh1pWGr+Kwl7SZXo1bR+az8pKVIYG
         fs6pqvXYxeDQiDsUkRia9dTS/zsBfd7zyLoyFQyi1tc3CBnxQqMpn4fSTwVTBWxDDUah
         bN8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        fh=VVF8RMFNjQfqzKGPjzFeLT8ivNc/SoHWZ/iXyh0N8w8=;
        b=e3RXl/hByyV9wIwSgWrflmWdIaTtKpNUYILCr109UL57Fn2mu2TcmKjaMcBOEvsg1X
         5+uK4yWbhxZavVVf4cpt7VvXT7Z4WhJyWphtJjJHoO0PWU9BMHnkfZhY+n8ysn0wMSyO
         PqI8lTKiu2bM2F+rxCaoReCwXBFNeQL9BTJ2hIS6t1Qkvm5GYeXgSAAkVdbj9pobwOKT
         xARHspizDkmEcH3FnqaDErpY+wIp6qTbrA3ejgnFbPS02/d6Dy6tUYb2vCLmiPhVXK0z
         Q5KKJXWhT8oHifmAfA4PJ9gLCPe8HPrqJQlCyeRsNhl2z3xu2i6Nrsx5eqfAOlF9ggoQ
         Kp7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797642493; x=1798247293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=cnuXksbzFbr8EnAOwJQDGd7wxtacn0ABJa3xSMMjTWRfiLJxjt2KetTdYQE3S9BaTj
         wM2N/D87aAWTOmsAUgphm69d7aXLJTQ18fi/k6LCuLBmT6inm30q66IhUsLm3mYyVXu4
         8jrvlePfLvsifrAoKCKUzJZvXwdG1/YJnL2JW6WYBnRton4ATzeZrNjVSdav777zCu09
         /tUqzP1/vVfbI0bHytTttum7QLgHE0hs4f99Ct1wVs37kj514Ho09AWzLAPhvwCn2Tqu
         HfQadZn0+tMGEPNWFmBand0zvM+Mr5VY1+lQFdKIm63JP5xrkOd2bOfjLla8G/8KYfRj
         273Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642493; x=1798247293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=WIDUezWffS1YD7lKegi0c/MvR48xYhABmNatfVTE+wnjra6oejj1oH0dIMIKW3FX4h
         HOUrxvjYrc7bJbv7MOqESta2SzLvubFlmogBR9kYcB6nsEvCyAUG0PmP9zL+K9IdEWiB
         cSEAyUw923iu0VEMv/ZixKWdTsc0jdUt0iuP2gMkHIj8tkSbm20DaBdP/4H9aILL6HD4
         gQwp9PeLqYzOn3QZgZ7nxsm+N8O239ws4MFUD9tCJ35eYff3WKVAA2OHjtymzUnSiuzw
         vBM7wKyMImP8bWQGY0uZZYHAPmI95QcQV9M8knqBpbrtD8Ux97+BbuJ9SIIuJziNnom/
         Fq3g==
X-Forwarded-Encrypted: i=1; AL+hErGwpf1ywuC3c8/l32Ed+WPVqO+r1NFGYOXR2aQw/0B1CiX3fZ5Uk9a5Pcsv69Zgxx/9MMC4adOo@vger.kernel.org
X-Gm-Message-State: AB4q+uHXo9axH2t7+ygX4SItnsB028wH621eCmp12hFLxU41MgaPsz0Z
	RcmHKl5mPzWSdBEZzTG3RS1AeuDlqCOjvWoK0N7E7b6g2XYEFyD/KyieriKNIhePuza9pKBBBVP
	UiMOpO3UnVkBO8HFhAAnY5uZixQ64b+btNwQuheRIHpc=
X-Gm-Gg: AZFdTZetunpmBV39oqTVTKjyzSCqand8pPuluq56Ve7z/IG7Rwoc7SX7N9n7JbyzKJ0
	azRZHjjmxBH9B59Vn5qeOfunA8etKVj8QUKqy/i3mOEJ/iRJXh3JsWbD67HjNns2nJeLxReuMsJ
	ujv+4gsl7yzmciIdtNBOWFOz3+2e3LolZs5MWv6ddxPVTLNXTgLz2llZN+kiXZqxdPK83j2ITTu
	JAjK1gA1chxGWUNpbYc5aDtImCYD3K1REqV06/2ZT/Mu/WqIdHGmKx6mhyR5SYvYGZXYw/gW9w/
	dz+QdkxWBRE8OYLS7wzqXxMt2rT9qsPd/DoiKsJSGxk5DSnBBmRfmJO/eSJn9ld45sGAgvcrAPY
	k2vrAEas8Zo+OkpN7j5Dui25Tngcvu1B6ql/3Ev6JJJNAXb/FursFCH2P2/w=
X-Received: by 2002:a05:6808:bd1:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-58542c07c73mr318605b6e.59.1797642492974; Fri, 18 Dec 2026
 17:08:12 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com> <ayWy1VwicI2CWpl_@linux.dev>
In-Reply-To: <ayWy1VwicI2CWpl_@linux.dev>
From: Kendall Clark <k@pentad.ai>
Date: Fri, 18 Dec 2026 20:08:01 -0500
X-Gm-Features: Aa3M54pHw-PyWcxttHtAyWCl8KMdf_dfJsi7NKMDxLG7A7pacsbL3HMTT0Rsmws
Message-ID: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

  On Dec 18, 2026, Shakeel Butt wrote:
  > Kendall, can you please test this patch.

  Tested on db76e4b3b62c (v7.4-rc7) with the patch applied as posted,
  against stock and against a revert of d9b3ce8769e3. All runs are KVM
  guests (32 vCPU, 6 GiB) on one shared x86_64 host. Arms were rotated
  in blocks, and each comparison below is paired within a block.

  1. Reproducer for the original stall (fdatasync, then a small append
     in a memcg near its dirty limit, peer cgroup dirtying 0/24/96 MiB):

                       stock      patch     revert
     worst append    1659 ms    31.9 ms    30.1 ms
     median append   1087 ms     5.2 ms     2.3 ms
     zero-rate sleeps   2114          0          0

     (Appends after periodic stats flushing only; 7 per kernel per
     boot, 2 boots for the patch.) The stall is gone. With the patch,
     the 24 MiB peer case takes 26-32 ms in every boot, against about
     2 ms on the revert, with no zero-rate sleep. That looks like real
     throttling on fresh stats, as the commit message describes, but I
     have not confirmed it.

  2. Four PostgreSQL servers in one memcg, each driven by sysbench
     oltp_write_only (4 threads), with 4/16 MiB dirty limits
     ("pressure") and at default limits. Median of 6 paired blocks,
     change vs stock; p99 is the worst of the four servers:

                            patch     revert
     pressure TPS          -0.4%     -51.3%   (revert slower in 6/6)
     pressure worst p99   -46.7%     +42.1%
     default TPS           -2.2%      -4.8%

     Under pressure the patch's TPS is level with stock within block
     noise (+-15%), and its tail latency is lower in all 6 blocks. With
     tracepoints in balance_dirty_pages, median per run:

                       stock      patch     revert
     zero-rate sleeps  25107       2184      57236
     stats flushes        10       2216     242878

     So the gain comes from far fewer zero-rate sleeps at the cost of
     about 2k flushes, while the revert flushes 100x more and still
     sleeps more than stock.

  3. Our own workload (a storage engine doing bulk durable loads in a
     16 GiB memcg with 64/256 MiB dirty limits, and a scheduled reader
     alongside), 9 paired loads: load time -5.4% vs stock (7/9 faster).
     Reader tail latency is inconclusive. It is dominated by CPU
     scheduling delay on all three kernels (reader service time is
     0.7 ms everywhere; no arm showed a stall longer than 400 ms), and
     the paired p99 ratios scatter on both sides of 1. The host was
     busy during this run; I will repeat it on a quiet host with
     balance_dirty_pages tracing.

  I did not test the always-flush variant, and I have no bare-metal or
  large NUMA results.

  Tested-by: Kendall Clark <k@pentad.ai>

  Kendall
