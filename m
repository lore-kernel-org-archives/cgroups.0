Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.83.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003635;
	b=e744Ip6F5YJGWLZQyW0ZzwLnyVfV8xT0jGVlxfenLKkt1NqhEjCo1DwoJmMrVhsKQiXd
	 v8qw35CjdPtfWeXnXg6pCJTQAVmHqaUrE85HoeRWxj6VAytce22LpYQlaQOIckgQsK3lY
	 Cs46WwnNzTw3v/q5gbbwI5iDrkdsA6YuGBauD36Gsl3zInv+rUeqNzOHuiO+TuUZS88oW
	 KN8I2onfVAE4a1XBzGIAI9UgP9QB5aFuNoDmFUvczVpQraC9/chHhwIwpsBSJa0IHZ5gr
	 b2EAmPRJm2MGxvU/VrEN1JtBOJdXX2u7oOihR/769BisRQvQV6Pe+uAULdhmLdw7tiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003635;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d0VOfFtR4xDz+wzIceKC/NUyQQYHIwfrof5sgjTXHUs=;
	b=RedNCGbLHO2+GhjNcS1SVNkObVH/nfqVvsk70ukIyVYvqoOq+wfauwMa7hg9Cyl2kCq6
	 wR1bAqazvP5R5vFahMC1Vailt3bqigpcKp1IXJ1PFPgORLcDAWai/5FZtCuLKUTROL8Km
	 0G7MT3wxOabAkn962QsYScBDLtQ6jcpmUMjlvW35BRyM3ZRylmYV7EBzgPlO1WIXfTXWk
	 OjLpz2X6mgSjZYV4NZXN4Ed9cLY1lFZHKDxsqnIY7uSCNm7CglmOs5wcoYR62d6flL0kj
	 FEODKsjfFVDnXpavpuGPMPWZ45W0yW3YKZpvJMxQat+jHGtZnB7wt3V/CLwj9poKiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hitachi.com;
	spf=pass smtp.mailfrom=hitachi.com;
	dkim=pass header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=hAR4+kXN;
	arc=none smtp.remote-ip=207.54.83.18
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [207.54.83.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF2F606A325
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 01:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF2F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hitachi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitachi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=hAR4+kXN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003634;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d0VOfFtR4xDz+wzIceKC/NUyQQYHIwfrof5sgjTXHUs=;
  b=hAR4+kXNvr68QJBfaRdxWJxES1VVIggRq4i4Zi8cseBrtj7VVnnD5mdN
   Eq7GlsElll9w0uWbcFimj20XSY3umw1iHrdz+XrJIzo679V2Icd0RQ+91
   W9hDN6fNy/8lM18axah6SQZA2j1bgzfLcvPnGqCCaaPvg5qPsUgqLY+7N
   c=;
X-CSE-ConnectionGUID: TnTVHk0bTJCacY9L0TEspg==
X-CSE-MsgGUID: sacVV4miRFm2eJiYavZgew==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="23730721"
Received: from unknown (HELO mlsv1.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:44 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv1.hitachi.co.jp (Postfix) with ESMTP id 9E9C1405C0F;
	Mon, 30 Nov 2026 10:53:42 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaMxHHC59Y0LXqaMxFT3I; Mon, 30 Nov 2026 10:53:42 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Harry Yoo <harry@kernel.org>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:08 +0900
Message-Id: <20261130021508.2135388-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <awb6bJ1-_8zeyTYQ@thinkstation>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation>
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

Hi Harry,

> This doesn't look like a patch for the latest mainline.
> Which kernel version is it based onto?

Sorry, I should have put that in the subject. It is against
linux-4.4.y-cip-rt, v4.4.302-cip115-rt63 (4550c560d01f).

Mainline and v4.19-rt are not affected: there drain_local_stock() runs
with interrupts disabled since db2ba40c277d (v4.8). In 4.4-rt only
get_cpu_light() protects it (6026be2f750c), which disables migration
but not preemption (on !CONFIG_SMP it is just barrier()). We reproduced
the problem on 4.4.62-rt73, v4.4.302-rt232 and v4.4.302-cip115-rt63
(ARM, !SMP, PREEMPT_RT_FULL). With the patch, our reproducer shows no
drift on v4.4.302-cip115-rt63.

I will send a v2 tagged [PATCH 4.4.y-cip-rt] with a changelog that
explains the race, and answer Sebastian in that thread.

Thanks,
Takuo
