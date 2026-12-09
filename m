Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787926;
	b=A5m0MgfsqW9Ttmpxl9NUzE58Y0F2PFx4B84z1b8bNK3s/wgKgOue6STbneUs6ZiG/4E0
	 SkTFafl8NtgU8UkdrWULvJmQ4CnNhQopWKwtwEMgGE+Xxfy9s+GUSYnto6KAKxDBeRfk1
	 UH6O9Q/AE1UbaLsq3fM6ktxbNqLumVmBk+ngeSlXDkQlesOYdUo1WtRqy5ywh0d00VPpp
	 ohjlfuJ7o2G70+Tqw/nQ1qWY2e/THELshI5EtyJxOSWGwh0qTlZP3Z1MIoWTHjr1VSs1r
	 KJxgxdd6lIgupJj5fxGOy1p1pzJ3/qtSO8Ce1dAt+vu9W6LSHpjtyGOVELGWQSGaQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CO-INDEX;
	bh=6ZXbUugX0D1lMaYxLSIAW3IIn6Rp1xtmPKfhg0KBTc8=;
	b=5dr6+IUykysVCEFyOAg3/wv3B2r6UhzR8oDI4T+er/46rCxVoOtiMEnjoe5gr2I5PP/S
	 CxAG8Y3rzPk/WlD5d/EL1b2IA8hEm3B6t/ituI06ErSn5uMdd5nUCEEJablsETSnMpw1C
	 cfQI8D/cCGSMZMCcpB95o2Sqb0dPPEbLybQM8GRtyBsteYh3KGNTB7D4NVLxWhV/zvrWy
	 YihZGTddjOzJh13ap4BA244qvigkE+LFISvCvHChafenOYda46/J7Md+HftZ5Em7CNUfF
	 WlcIm9l4Fycd5lp5LwjpKD6pKnFChKmDdxzBwSQ+KXsUSx0UxOuR9+oQW0uuVkborTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qJJki1Td;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6E3606A320
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 03:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qJJki1Td
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id CE8186B06;
	Wed,  9 Dec 2026 04:45:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796787914;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From;
	bh=6ZXbUugX0D1lMaYxLSIAW3IIn6Rp1xtmPKfhg0KBTc8=;
	b=qJJki1Tde4XWyTIPyjt7QPTgj7Hc4qpdjKFvGe6uttLqkvVUM6DnLPBk+O11Xyk0
	CXTHaNwNrGex4+pd22V1xFdqFA5+DSWTy10fD3Vay8rXOLStsJRfMLgxne5YDcWloVs
	RA95X5X6BBYvon6rjRX3IrxFOJbfYAsbA91sSnasCNs8i6ooGN9aeZMnn1m4maA4hxu
	TgTc6QNf/iCHSrNUhBmQl0D1whuwF1aYWJTO43xIpFGwS+TetmLwKLnb7CMNqkl3NRV
	MPchBkGZgEU7uytlfIQapKcmLj2ENu4lE2eKywLT1a4yxYBprkCVdI8G8xPpidCIdWo
	t9rquKfLpA==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 9 Dec 2026 04:45:13 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>
Cc: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	cgroups@vger.kernel.org
Subject: [RFC] cgroup/dmem: which cgroup should a buffer moved back by another task be charged to?
Date: Wed, 9 Dec 2026 04:45:14 +0100 (CET)
Message-ID: <20261209034500.665907-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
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
X-CO-INDEX: bvYWFv5Qpb4kypdfGTZ7mwOaNzSma1ocPfkugjXZ2x0=

Hi all,

Today TTM charges each VRAM allocation to the dmem cgroup of the task
that makes it, and eviction to GTT frees the allocation and its charge.
So whoever moves a buffer back into VRAM pays for it, not the buffer's
owner. For amdkfd:

  owner allocates the buffer        -> charged to the owner's cgroup
  buffer is evicted to GTT          -> charge dropped
  restore_process_worker, a kworker
  in the root cgroup, moves it back -> charged to the root

That is wrong because, for the owner's cgroup:
 - dmem.min and dmem.low no longer protect the buffer:
   a 4 GiB buffer under a 5 GiB dmem.min was evicted again in 5/5 runs.
 - dmem.max no longer limits it:
   a 2 GiB buffer stayed in VRAM under a 1 GiB dmem.max.
 - dmem.current no longer counts it:
   it read 140 MiB with the 4 GiB buffer resident.

Measured on an AMD R9700 GPU on drm-misc-next, with one eviction and
restore before each test.

I have a local fix that records the creating task's dmem cgroup on the
buffer and charges every VRAM placement to it, as memcg does for a page
swapped back in. Attribution then looks right. What I am unsure about
is the limit. When a task other than the owner moves the buffer back
and the owner is at its dmem.max, should the charge:
 - a) fail, so TTM evicts the owner's other buffers or falls back to
   GTT (the memcg swap-in behaviour), or
 - b) always succeed, leaving the owner over its limit until its own
   next allocation?

With a) the owner's dmem.max holds, but the owner's limit can now
affect other tasks. In my tests a KFD process whose dmem.max was
lowered below its page tables stayed stopped until the limit was
raised, because page tables have no GTT fallback, and a task using a
buffer shared by an over-limit creator ran from GTT.

With b) no task is affected by another cgroup's limit, but dmem.max
does not bound buffers that other tasks move back.

Cgroup limits and shared buffers seem to be a reliable way to start a
long thread, so I would rather ask before posting than after. I can
see good arguments for both, which usually means I am missing
something. Which would you take? I can post whichever seems best.

Thanks,
Brian
