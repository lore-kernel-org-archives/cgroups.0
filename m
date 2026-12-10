Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931583;
	b=pRKDDkCgdPTGe+RSyiTTLcfAvflSqxw8qbu9/MxyVN/NpsccPjKVAJhsmEO2nr7Z1OMn
	 xSZ7HHbPHSJ8UOyEaRQprreEwaaCab9vmEJ43+gcBNYaC8jGkz2uYmV17wFIzQafVNby2
	 KHeah3oJjabsO+gC02bs0L4fxRGdUea36mlJmYOzcXGIm1NgOAcMkhitDxiNo1h1f1qFD
	 P3a6+fYQXS8qtPGcX+zEOgxPHTrlScq8AKjMDFDzRVZk+1RC3+0tE/EiOUR9+qVf/YcYV
	 6/fJzyykDIfQoNou0/QPYT9z2eF4CIeZhg0Oa+2DHA8OLdVx2AGSH4ze2RjVcxAF4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A2mCr4RE7MJQ0PY1F1Lhk3zHsonA6oI44TllQgES0c8=;
	b=iklnmEjR6Hvor/5FajK6NDkpK9lWJzzvLnUje/qKxqGZWijRelVFVaOBZLKx9jjJz2jy
	 XK9vkD9nOET5Xlc9AqymdLUfuhENYuZhA00CMC4VWw/PnPvTAifsFJwFIluY9s7WYG3JQ
	 cUDQVYn8xPELgoTBeivnZn0pkKj5aNl3sXiueZywXu+VQRiw1l+YGScnVrSrVDswJ6vmj
	 BPvrGWnYXs8hzVWc5plvZ5DNugzpNtBenFf8rFA17KH5P5tL77sBqKkmJjrpxZCsBQgki
	 DDhh5QIjrE/pCnQwuQclWZfe5Abqzi6cJyy3yFygwVAko2a/U2sIDuWO6b9NVmLGkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JK9YxIHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEF0606A31A;
	Thu, 10 Dec 2026 19:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JK9YxIHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228E81F00A04;
	Thu, 10 Dec 2026 19:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796931582;
	bh=A2mCr4RE7MJQ0PY1F1Lhk3zHsonA6oI44TllQgES0c8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JK9YxIHvAibANkPcqA3x8/OiGheboPzy96d0Q5HBFKzcfMercr6OU6XqrqKIOfT3Y
	 BEIyC883Jwzvuq/JpRVDTNtPEyj5o4P+HeF+szv0mt07ePt+VcrdMZqy1/CdWpmvZw
	 lXDECKjopAb+ZbkYEG1UFAMQ7LlRKQP0GtEZZ254=
Date: Thu, 10 Dec 2026 11:39:41 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] Revert
 "mm: memcg: skip the RCU lock when the memcg is not dying"
Message-Id: <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 16:38:55 +0800 Hui Zhu <hui.zhu@linux.dev> wrote:

> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> 
> [LLM-generated eye-glazing wall-of-words]
>

argh.

Please have that empathy thing.  Understand that your recipients are
humans who are buried in this llm-generated-etc.

The first thing we humans ask is "why should I care".  So tell us! 
Right there in the first paragraph in three lines or less!

Fortunately we recipients have LLMs too.  With some prodding, mine
produced this changelog:

: A memcg stat update which races with removal of that memcg can be lost
: on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
: workingset shadow-node counts slightly off for good.  Found by Sashiko.
: 
: This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
: 
: That commit stopped taking rcu_read_lock() when the memcg is not dying.
: With CONFIG_PREEMPT_RCU the task can then be preempted between that
: check and the stat update.  The grace period which the css kill path
: waits for ends, reparent_state_local() moves the memcg's local stats to
: the parent and the update lands in the dead memcg.
: 
: Disabling preemption across the check and the update also fixes this,
: but it measured 0.5% slower than the revert.

What do we think of that replacement?

All the words you sent are potentially useful to reviewers so please put
such material below the "---".  It is still accessible to interested
people who follow the patch's Link:


