Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851766;
	b=f9oNEEEUAA4ukNN0kVhWEy/ZvrpS0tTxO7bHvYuwqEgdsl08qdhPWuv9Y7qoFw0bb64D
	 xY3A2Gz9LdHOjanMda7/cyy5Hf9v99PbU7X1t1oTr9phXOia7qMuFr0L/0aJ6usDuA4GR
	 0iQZnmuD3pZDGP4g6U0HdP2vr4F6+xW3uKuTIzwfd2FInLJGgmf/ukvcdideaPqSe6CIf
	 UpsoJ50YHFcxhbY3zDhSSUMLn0mqAJdgV7ICdXah5Osq44tzqhU34S9i/hpycE6OMtqtk
	 fATIdzVR0PXyS4b1o5E09evFhQMEyLkbxm2OaB8ZdruQkXXcxiBR9mUq+3M/CVafnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=j6yz4h4XyhD75q8bnHg1FX0C/MbNW+tCGr8kzO57CVE=;
	b=nMbkKMZGEGah+Z6jnuEIUwizrP9qIBVColsUUCCpt0VFNZQdb/tXIav/3ARczw1OzjTY
	 3Ba414HLaRz98zlorUY0CLIJ9UmvUqi/EoPpKejnAUhtn9rXjLAZMJEUc77F60/wdZB0l
	 2er36VqY9fHyFGf6CXLk8PHhne1qElLxWfXO3kJ6hD0nn+q6rEQiLSK+GhBzXHpklgO9r
	 0KpL2csR0EOzJtjeteD7Xd/VjFowukYaZ8dtGIF4Myk2MUmKPx/z0G12txycIchZiE/ct
	 J6UvHTw2IIiHAZIrqHNiEpXQ676PyfA4T0iSoo0Aql6X2XPsjDpWH8d9dcOj88Buidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=OrVfjs5Y;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28EE606A31A
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=OrVfjs5Y
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 8875A6B14;
	Wed,  9 Dec 2026 22:29:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796851760;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=j6yz4h4XyhD75q8bnHg1FX0C/MbNW+tCGr8kzO57CVE=;
	b=OrVfjs5Y4xGMzCbl/IMgm8vzHcpxuhazCX8T3J4iaTlnY34YcexHPcwttodgB89B
	ph7YWiZyRZHomf8lhjfNDDFNe/Tntm8Rw+WlB2IRUf2yva9TYP/SPyQFsh6hamt4r9D
	iduaThWxIccpKi4HY09v6fskEg/3+hunB0T4BX3Mqz60wdoilv7y08AzcC6rhEu2oTq
	4rVozSagHhaYgiHdJlxlBgvT5CoqtIX0o7kouK/IyJaeTNgBzpdsRW7KkZmSkNhY8EM
	wfQpNfA+oUe7zs8rbdS5fu3uAT+/fB9O7+oPfuLFm3Ff3eI4QXkqtBJmuJ2q6UZljF0
	WGey7BOThw==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 9 Dec 2026 22:29:18 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	cgroups@vger.kernel.org
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by another task be charged to?
Date: Wed, 9 Dec 2026 22:29:20 +0100 (CET)
Message-ID: <20261209212725.81184-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
References: <20261209034500.665907-1-brianwitte@mailfence.com> <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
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
X-CO-INDEX: adOIzRZcNNvN0EHURl+Jd/GRHWkAhGH9Qjel0VBDMpY=

Hi Maarten,

On 12/9/26 17:40, Maarten Lankhorst wrote:
> Failing would mean glitching. Charging it only to the compositor would mean that process can go over limit.

Thanks, the compositor case is a good one. Here's how I currently see
it, but I may well be missing something.

Charging the compositor is roughly what happens today:

  client allocates     -> charged to client
  evicted to GTT       -> charge dropped
  compositor moves it  -> charged to compositor  (client escapes max)

With the charge kept on the creator, a limit hit would be the last
step rather than the first:

  creator at dmem.max
    -> evict the creator's other buffers
    -> else try the next placement (GTT)
    -> else fail

So a compositor texturing from the buffer should keep working, from
GTT (one run: 532 -> 40.5 GB/s, no failed submissions).

What I think can still fail:

  scanout pin, dGPU      -> VRAM only, no GTT fallback
  creator has nothing    -> nothing to evict
  left to evict
                         => atomic commit fails = your glitch

amdgpu, nouveau and xe (DGFX) seem to pin scanout to VRAM only. That's
from reading the code; I'm writing a test for it.

One idea for that case only:

  - driver sets a flag in ttm_operation_ctx on scanout pins
  - pinner outside the creator's cgroup, eviction didn't help
      -> charge the creator past dmem.max instead of failing
  - overage <= what others have pinned, visible in dmem.current
  - creator's next allocation evicts its own buffers first

CS and driver workers would stay held to the limit, since otherwise
a client could escape dmem.max through the compositor.

> Maybe double charging shared buffers would solve this, so that all clients would have their own counters?
> I don't think this would be a great solution either.

I agree it wouldn't be a great fit either:

  - counters are hierarchical -> a common parent counts it twice
  - a TTM resource has one pool -> whose min/max applies?
  - the move-back question remains

To sum up, what I'd currently propose:

  1. always charge the buffer's creator
  2. enforce the creator's dmem.max, evicting and falling back first
  3. for scanout pins on behalf of others, either
       a) fail, and add an exception later, or
       b) the ttm_operation_ctx flag above

Does that seem reasonable, and would you start with 3a or 3b? I'm
happy to wait for other opinions before posting anything.

Thanks,
Brian
