Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427342;
	b=h4jl0SXlcCgp5CcKiBLSlH7rEJqJVjfD2dkv3dVzUgQucw904jneXwo5tq9BbOrJeol/
	 A11byUHYIbQ9HAIV/FGxx/Bq5/6629Rfmv/VXuXjCUU7as8AImszCQ/rJZ7e/7Qq6mFUV
	 dFR+BZDCPn3wJ8DBteqlJFfiOK1/uT2xVvyS4HtzkxDSuc1HAu0d+g0tVwFHXF1VfvMpF
	 ZhJ9AFY0VyCS5/2WEdtofbcixAj1Yu9Kk7sKrasJKM3vaFoNZthCOz8guinKjSq6f7zUW
	 BHJ/xGBNhv52lV4URNnclZE0hBJ49zm0Q9lRpKTdIz8WDyp3+fJMzRmlM4CW61/0A+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2eWpjHR5G0wQzIeIdWm/wrbQ8A1qiuljTfroyDaZ9V4=;
	b=p2nRSxvvGf3qpUQRhIdLsbeyhmInSXpHxg2k19SY1IHpHRnBPFhVrBhg+aEUzaCK54GR
	 283sKo4HjJDTfnCPpxlXww1OzrGtM91XUwLvM2pwH5gFhzlDyGzbvwAOz0AFHy1vEu6DZ
	 oXGYgPrQjFgnM4m161El74lB7DuMWDmVfO6uPyG+6+NHl9UBsmmSiNnXWSYhQIyVDxZ8k
	 j1kkjWQ/VBRScN1Bx+O82yHsc5cTLO4O18aouPK6+nyE84sSJxusYBC5UOAmABfLhaGSk
	 /xMxIvBxfl+o05e6ghYXYkhsWVemSrS+HSoUOyLMiBsTrY9Goc32ngLkR/n2PahuewA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hQbLvvZ7;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0F7606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 23:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hQbLvvZ7
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T+o2WGXZZzFJAEF8wJbsvfYY09DNP4VfQSpi+hbpW/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796427339; v=1; x=1797032139;
 b=hQbLvvZ7u6EDSY97nFA6aOEaNLPGmjbpgaUsOd8AYHAXzBlmehS6TieqjcY6AeKIONf+X1JN
 0vMOUxNE+Hsk844rxCzmHd8igAqELcrMyvmaU1nHwtsPf/EP50s/e0E85AHJHhAGFskAnZ8FbT3
 ik0B3jcO4wt/Ql0WvuJn3n2Q=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 891515435daf85b9;
	Fri, 04 Dec 2026 23:35:39 +0000
X-Mizu-Trace-ID: 891515435daf85b9
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 15:35:33 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Espen Tveit <espen.tveit@outlook.com>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T.J. Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, "cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, 
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-ID: <axNOCs88_0jzptTL@linux.dev>
References: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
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
In-Reply-To: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>

Hi Espen,

On Fri, Dec 04, 2026 at 11:16:50PM +0000, Espen Tveit wrote:
> Hi Shakeel,
> 
> While experimenting with a TLA+ solver (warpspec) against patch 12, I
> found two races between pass 1 and pass 2. Details follow (LLM-drafted,
> cross-checked against the patch code):

Thanks for the report, I will take a look. Can you also run your TLA+ solver
against patch 11 ("cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze")?
