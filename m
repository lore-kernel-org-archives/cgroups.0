Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712458;
	b=Kx8SonzvcG3DXFHFrTiUQ1Mkr1ndNwFKSKLjnwM85eoVO19xKdMG/ro4oRkxUAocZ+aT
	 ddRmsPf/MBmAoHEBT5/dNMhBCztjXBSiK8OaGJ87sm1y0mAYFU1O5dsCnCWpfnAMmn2v7
	 jLwL6d85+cfuHCFXnbd3ECQQ6xJazhisv7/c7ulaeTFMfOOHJ+3U7SxLDyqFY07sr0RM/
	 Lj9WFYscGyCjVRm4VhiSMfSIEkJrIscOf4pHcs+vN6bvsLlzc065SDbrOGJfD6TNW0GhC
	 6bP0hgGrdFUMNdQ642IArATYxIG0D7gJDgeLo4Bfun7sAS7iZz/Y39eWDXShQV7/lIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuysXKPAIv5JJZNTmWTzcg2IWCY7NvMPASwUiEiwbMA=;
	b=pPoWDxvELuwTQ5/L4MLeAd6UZIGTZ38eC9QGsBA9OyhgCMivq5c9ewVmyafRFlcSJqZx
	 HZ/TLBSKSGCDwo+MT1W/LRQsWzOkMvfmxcC+Mdb0JR5bLOo04xJUeNOxJ7QguWXOoCg/S
	 91azXHZp2UkNTQw3vD/gF1N0OGnFdlDS9Kdj0+gYc1B8Iibyzj5ScJmhoEw2gPJiq4ths
	 1mh4zyrCDEzOAcOfoy30ibH5VeVUknzdkroWHWzZYDiTdb299TBi0sHYQr0WuIXZhfi7c
	 lqv03CePBD0QFpJ8swPA4FR817U+CMlofpua+FQPzu1LfnHrjs/g7HoBVbLxa8Ax3mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azgysfxl;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029CD606A32D;
	Tue,  8 Dec 2026 06:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azgysfxl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712458; x=1828248458;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HuysXKPAIv5JJZNTmWTzcg2IWCY7NvMPASwUiEiwbMA=;
  b=azgysfxlYIwY3OB9NMxZwyA9neLe7OvP5M4QT75c7iTsnZrUNL+3t5L/
   qvLvB0LENT6yl8w+tvnL9KHHF9zA5VlyYDWfK00oE+HNZtfyg6EvNGMN2
   fqv+UclloiyOoVie3S5bcc7uOIGx2pv3Z2afa54I5zVBTUNNEGYcphxng
   rASpVMKm4SkrlV4H8WoQusf62b/p8H1BTDg/FI+AHCTahh4xqh3hNSpTr
   Ac1ZlLKp6LaFWdqE7c2nlYk1M87i6Py+pGg7VgtftWdfLML8j8s883NEH
   Y80UQGTRE2Ne5libI1IRkPULKuCOtNIpVGhu7AcngeJLsSONxM4uEdEPN
   A==;
X-CSE-ConnectionGUID: Y7H0rTjRTXSKXk4yCz8P2g==
X-CSE-MsgGUID: QFx8APTvRbqTAk4qbhWmcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543219"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5543219"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:47:38 -0800
X-CSE-ConnectionGUID: uClLPfx3SNeym13n2sNhFQ==
X-CSE-MsgGUID: RSFgS7ScQKOcvwmi16998w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15194191"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 22:47:32 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Cc: Kris Pan <kris.pan@intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Waiman Long <longman@redhat.com>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [RFC PATCH 5/8] net: Keep core-managed IRQ affinity automatic
Date: Tue,  8 Dec 2026 14:44:10 +0800
Message-ID: <20261208064413.1613273-6-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208064413.1613273-1-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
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

napi_restore_config() re-applies the affinity which netdev stored for a
NAPI instance.  After the genirq provenance change a bare
irq_set_affinity() is an explicit pin, which would stop runtime IRQ
isolation from redirecting a queue which is reopened or reset.

Use irq_restore_affinity_auto(), the non-exported helper which restores
a recorded placement without changing its provenance.  It is core-only
on purpose: drivers keep using irq_set_affinity_and_hint() or let
netdev manage the affinity through netif_set_affinity_auto().  An
interrupt which the administrator pinned through
/proc/irq/N/smp_affinity in the meantime keeps the explicit provenance,
so a ring reset or MTU change cannot silently re-enable automatic
placement for that queue.  The provenance is per descriptor: a driver
which frees its vectors and allocates new ones gets fresh descriptors,
which start automatic again, so a pin on the old interrupt is not
carried over.

Initial queue placement is unaffected: default descriptor setup and
the driver hint path (irq_set_affinity_and_hint()) already record
automatic placement.  napi_restore_config() is the only place where
net/core re-applies a stored automatic affinity with a bare
irq_set_affinity() call, which is why only that call site changes.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 net/core/dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0ad..c7eb6086f4d3d 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -7762,7 +7762,7 @@ static void napi_restore_config(struct napi_struct *n)
 
 	if (n->dev->irq_affinity_auto &&
 	    test_bit(NAPI_STATE_HAS_NOTIFIER, &n->state))
-		irq_set_affinity(n->irq, &n->config->affinity_mask);
+		irq_restore_affinity_auto(n->irq, &n->config->affinity_mask);
 
 	/* a NAPI ID might be stored in the config, if so use it. if not, use
 	 * napi_hash_add to generate one for us.
-- 
2.43.0

