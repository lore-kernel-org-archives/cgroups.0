Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956321;
	b=WWMxh1PiPMeCKA17nTuRs+fDyWR8UC/jzu507syXZw25pRvNHWTf6HBAnbIYBG8Z0Ebg
	 DJalaWQXcOiO8IjD7I0VVOVl7j0oJKizd8HfWNNpMDU46z/R5ej6PtaybyKg7czlNagf2
	 LuvrbbsDJcUsJdKzVR9UhZZ6c1R1GkUW3Aw7qM3PrOZtO2iAlt2X73wEJCxYA7pYqpmrT
	 /f9BdqoAlwmK6NI07ofmL4L2Xv8MRNK5cK0IBh3CIAhCkJWf+rPAJoNdowqg8vwbcnfwB
	 cTsnurZMJ0crg6HgsJjNVsXZ9Nz+qz42Oh29BHfcd8vU7RW/8M1d/8JDe/Bn55fFVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956321;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=y3fOvnRcLg6VfWNGmxdtQ0KwAKLo6AssKb36YfzPhjc=;
	b=XUnikcVV/VRA8Q0lcIdiLULWjHrdNi8X8OS07oHEClZWg/wFskDHObomWUL6tYb/JY0J
	 7yX6/sC1EF8ZfGcA+bjaEAKu8W666UcB9EVbE3NB6a01Htun7mwi+G78/brhQns8DakuJ
	 S5ut6PYVrGcAmIo/4mawPNbJuFoPt6MYZimPpeqSHP0KxqcW+8Jgn0B/4ScD1ejNQ1Rrq
	 a7JA8DPH+TdkwOpnFSP70UvASqriwxR6/HWKIiJa439NYC1SP2popzyUSWyTGlrDFEu7u
	 2f1CcQ6xIYySbZJdcFOlK49VQpVq79sIdH+5F7OfoFJSmTzVO7KAeXyRHTVF9vdkzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l7ezF3OW;
	arc=none smtp.remote-ip=91.218.175.112
Received: from mta0.migadu.com (out-112.mta0.migadu.com [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5488E606A31A
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 02:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5488E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l7ezF3OW
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r+45GIBMm3o4fGwjfGu/Pt7SYU6zSTUQfvoKPoPn2z4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956318; v=1; x=1797561118;
 b=l7ezF3OWcNzkH3giiGWl/PH01RUTJ83+6g21CvfOjVcofO0/7oHZxy842k6eY96MeGlVmrED
 mwP3YjzTxlrabpjqdbT+BVaUA9wdMDeFf5enbOi70xX/LESCfm9hn4iZW7mwqwYOUpEqwdfN9Xg
 8Ndmz7EbgpD8i/C4pphpkUYQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 21140e69e76ce613;
	Fri, 11 Dec 2026 02:31:58 +0000
X-Mizu-Trace-ID: 21140e69e76ce613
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
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
Date: Fri, 11 Dec 2026 10:31:39 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Hui Zhu <hui.zhu@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
 <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 03:39, Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:
> 
>> From: Hui Zhu <zhuhui@kylinos.cn>
>> 
>> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>> 
>> [LLM-generated eye-glazing wall-of-words]
>> 
> 
> argh.
> 
> Please have that empathy thing.  Understand that your recipients are
> humans who are buried in this llm-generated-etc.
> 
> The first thing we humans ask is "why should I care".  So tell us! 
> Right there in the first paragraph in three lines or less!
> 
> Fortunately we recipients have LLMs too.  With some prodding, mine
> produced this changelog:
> 
> : A memcg stat update which races with removal of that memcg can be lost
> : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> : 
> : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> : 
> : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> : check and the stat update.  The grace period which the css kill path
> : waits for ends, reparent_state_local() moves the memcg's local stats to
> : the parent and the update lands in the dead memcg.
> : 
> : Disabling preemption across the check and the update also fixes this,
> : but it measured 0.5% slower than the revert.
> 
> What do we think of that replacement?

Great. Ever since AI came along, people's commit messages seem to carry way
more information, making them really hard to read.

> 
> All the words you sent are potentially useful to reviewers so please put
> such material below the "---".  It is still accessible to interested
> people who follow the patch's Link:
> 
> 

