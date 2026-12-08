Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700126;
	b=5gf6j2xSkR3T/z6el4FhRJ7Ymlpvp26iIki/c5ACffeFhTJeXcZXFukU9LFD4Qyfpatb
	 R8kYAv39uwBkIPdCV44LOt0LJN+cQMDgTWwUvsomjGycqSZp3NrmSy7GT/5rI8Zp91+Ss
	 C07MNmiAh3n9T6VilerZtR3pb/c6RtpV1uKhGBoKDMRdiNv9hZ0LkmQJPzFDojSLNTUJa
	 62qTpgZzGeFtYGv5ncbayjfenQT32GEyIQDcnrZ9kbi0xv5uBgKGIFIQ1NOExSUjTa+Dy
	 qjDyLh8ZztJb65jMIoV9H4s8yooYahG0lEMyImAxE1XPLzYUMLnqy1qKMHCzCkfdrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700126;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mqe6QA3fiIyVzDT8gs6PbkOTBiMRJGaBFjiFonemhhU=;
	b=JUQ413n6tGeCmTQ45dqqT+hbVso1nmcrTpdc97z1PA/26Xyocg+d/SKMJ0vfwLEVuZhS
	 fEMwYbqVMd22douwA+xJ6mVdGy8Dq5YQMhr8ZmqYqBNEKRFirMbIh2UF5krFyVGyo2l5I
	 FWE6+ys8Rioo0Qo+vnUbw3/kOF3HfNglrY90TUWuZywp3nHALq+JTyydrMyswtzRiB4LH
	 mHh64vKA/u/jQgbmP3Z0pRYWV9y45CSBlEwuUueakWkIIYIv8Eb2AYB8EJs2uWiJr+DQ/
	 LVjpRRszwsAQXSsv4oqDNhUnfb/Jr6n/LrD2GqsfuaDCKfDwjNN9PjmmB/BjbIaEtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FQ77FOSs;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9BC606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 03:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FQ77FOSs
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0W3O7vpmtzuFq5ctiWrhogAZDnDHC6+Xp9O90tIjaSw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796700124; v=1; x=1797304924;
 b=FQ77FOSsmW/peOuXs/vur5GNeWc/P/9u/x3J2ua6ZJ3xdwQOJckJc4cQDWoFLtScJjoYP9z4
 ryBbuDToacOhwAA6jcQD/UGli9/Pvb7PaLXlJArPHkGZzoBWS27YtXQZJarNJjP9A1K8eIQFvy6
 3S2kEdLKJPa0hXD+csn1luBU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id dfe318a062e0908a;
	Tue, 08 Dec 2026 03:22:03 +0000
X-Mizu-Trace-ID: dfe318a062e0908a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:21:58 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Harry Yoo <harry@kernel.org>, Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
	linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axd31pIk6XCEwOsM@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
 <axdh31IhAVHrPvkS@fedora>
 <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>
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
In-Reply-To: <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>

On 12/07/26 at 06:59pm, Andrew Morton wrote:
> On Tue, 8 Dec 2026 09:48:15 +0800 Baoquan He <baoquan.he@linux.dev> wrote:
> 
> > > Now Sashiko looks happy, good.
> > > 
> > > I'm bit less happy because I feel like I'm overcomplicating the fix to
> > > optimize things prematurely.
> > 
> > After fighting with Sashiko for a while, I personally feel that we should
> > not follow Sashiko's threats and suggestions completely. We need to find a
> > balance between maintainability, readability, and closing every gap to make
> > the code bulletproof in theory.
> 
> Please yes, it's advisory - don't make undesirable changes just to shut
> it up.
> 
> > Sometimes, when a scenario is very unlikely
> > to happen in practice but closing it would greatly increase code complexity,
> > we should have the courage to say no to Sashiko. Personal opinion.
> 
> Well.  "unlikely to happen in practice" isn't the threshold nowadays. 
> Another question is whether LLM-using bad actors who are using
> LLM-crafted code with 16 CPUs for an hour can hit it and cause trouble
> when they do so.

Fair enough. Will remember this and quote your saying when we meet the
case with potential risk. 

