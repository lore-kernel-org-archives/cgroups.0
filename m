Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987318;
	b=Nf/xXT5733jlvpEuJaj9AtD237S9KT98tgKpQIqhXAoUXGewGA8fWyVqjOJiVF2uE8bK
	 qkrwSYRFnj1pQAeD7BJqDOccm1UWFFpq2zA/w1vGsQZjbDL3nBWuYIsjyuUyfZ9VSZezl
	 YcmNOZeul+CWdPRYFBajMtZnAKE9dUHeVUlDdTDJBCMJswdvAccJuzP9iwcINIWZmD+Px
	 E3W15+z6qZJJt7xYSxWw2vlLqTBz9dRqqlKQ9dZ06RQiK3viEMdncEpZG+R24cU08Ud5W
	 XPsv53x44PyNGkTWPNPF3ZLStjl7NJUuuggi9qx5akE4dEsczWLIDQAUiHb7a4B+bVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V7nAOadO7vbBsMJcc+JUTSPWUSlpno1/mjsCdBgtG3U=;
	b=eSQARNStJSpbR5T+TAr73VcSspGi5J/3O+xVin196CLgDmvXZ/aHa8EXxCoMRtrWUgKH
	 0MjxoJBZtG0Mz/xA1lrCFepx8Ewp8eLM27zEkqUUNKPjr3xpSvB4hXGyHXZhrtzlGgq8F
	 ozQcNiXO529JoON8Ni0bv5Q7WHtGgdPbJFhxgS31gk7ufn35jIfq0a5ck8fQGf04p33oU
	 c9ujVRiueuTPVyiJdYLOojuYgb3XtMotzAvv/pRk9w9SZmIJSUYr6ilAglM3RRSIC1vC1
	 k4DFkgf2IrntoMQd5k4IuVydXYxpekoyxLVumpIzqIzEju3habfapwpqJoKddTbgUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+0isCsG;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B91606A325;
	Fri, 11 Dec 2026 11:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B91606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+0isCsG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796987318; x=1828523318;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V7nAOadO7vbBsMJcc+JUTSPWUSlpno1/mjsCdBgtG3U=;
  b=n+0isCsGgeobchOMsEtUalG+QvkGizRIxdxTQbYC1B0r9TgUj/seowRk
   yxqRVGvt4UH2Z9/4H5tNUj4jBvj4301QKKrYrLw2csVOqPfLXaXVK+UEV
   LxJ6PXEd+6lafTwOQ/6J6bPvXbzmkyNGSt010PMF53ox2I1QWhCMnrkzf
   E+f4stTmFoyydJcafPY4PbOKIKiRyxnt7HI8QlN+hkj1UdKnq/cKPbY8q
   YOE+vLFH/QdmeNNFcfYUGk2GYNGQuRFM7xtkFAea8UaUqdSGN/LheciAR
   BgwwRW+yLCSHMvGLM+XGEMavuVH3meqNrcmFEegQr9gk3BVEimjvAfWPZ
   Q==;
X-CSE-ConnectionGUID: mZvwkaxaRA203DvEaaiUYQ==
X-CSE-MsgGUID: 5vEG9lquRiOn+Ewe2U/o8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021848"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6021848"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:08:35 -0800
X-CSE-ConnectionGUID: RSTcCJOZQaS3NjscvwUAQw==
X-CSE-MsgGUID: YMa1azKEQ5C+oAuHxETmJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15723828"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 03:08:28 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: kris.pan@intel.com,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Michal Koutny <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Joerg Roedel <joro@8bytes.org>,
	Steve Wahl <steve.wahl@hpe.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-hyperv@vger.kernel.org,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	John Ogness <john.ogness@linutronix.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [RFC PATCH 4/8] x86/apic: Support runtime IRQ isolation
Date: Fri, 11 Dec 2026 19:05:40 +0800
Message-ID: <20261211110540.3338896-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87mrqei5u8.ffs@fw13>
References: <20261208064413.1613273-1-kris.pan@intel.com> <20261208064413.1613273-5-kris.pan@intel.com> <87mrqei5u8.ffs@fw13>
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

On Wed, 9 Dec 2026 20:58:39 +0100, Thomas Gleixner wrote:
> That said this whole series wants to be put aside and this all needs to
> be redone from scratch.

[...]

> With that the selection mechanism for non-managed interrupts becomes:
>
>      av_mask = vector_available_mask & hk_mask
>
>      if not empty(av_mask)
>
>         result = requested_mask & av_mask
>         if not empty(result)
>            return result
>
>         // Let the vector domain sort it out
>         return av_mask
>
>     else
>
>         return requested_mask
>
> No loops, no node handling, no widening or whatever. It's a simple and
> straight forward cpumask check.
>
> No?

Yes.  Exposing the available-vector cpumask from the matrix allocator
and pairing it with an opt-in activate_with_affinity() callback gets rid
of the entire fallback/widening maze and the per-chip flags cleanly.

Thank you for taking the time to lay out the full sequence.  I will put
this RFC aside, send the standalone fixes from step 1 first, and work
through the rest of the refactoring and integration in the order you
outlined.

Thanks,
Kris
