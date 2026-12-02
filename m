Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182211;
	b=Uju2TefWGoZi5Q5iEsVbgD2bLu9uDX7lYv4hzpXj76WmPg+ZyH92ulz4oRISfIDZVkYL
	 E2RhK/4Zylno9xM9cvzGbBKVj/t1zpNQkUpKOSsqVtahCksVZxUAocgP39g56EUcjsZ72
	 2HnYzWHwsgK8fJQNRtS7agBC1F0tN4R45NPAJwE2pMlBo0dX/Dbib8LwxPmursZnv2QXG
	 5huE7M2X9i36M4O8jX/jE97/nJ6F4REf00YLNA2A7RuB9rCOgTqLjymVhxJ7Sghb36/bc
	 S7DzDI/J2FqAoUFWRlQYWtrzRmNqxI0TXcOi1o4/r2tiMs+x5VoZ/U7x06yZW1LIqtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182211;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=gZFUKV1WScrgFvpJNirb1ue3+xlGRLCdmWYfC/E9llg=;
	b=cvHwHpcwty1Mpav+66uBXM5tY5iI9N/g5rV4EPYBItdlWejdgbBdJlAEEKBhjKtWUUJx
	 ogF4oDo4MCUFKKVQvrODavoUe58IhMSs5X1G3ltE+O/qLrxUAA2pvhqDeYDTLF+InNvN+
	 XXRTQOWexNjH7dOpGBXYndG478g1n/v4HMizxQ3TBgWxrDeWDh2e3sMW6o5W8uaXgNC1k
	 O5+FiEDmznKavYcG+JqfU+/DDZIqF3bYR8+rZ/g9z+mDAWxM0pXJ/sikJZ20NcoaqseVw
	 xb/tzT0M3wZMYAILI7fM47ggxGZhXkCBfjY0GLsMiS1EryD85PYQTGvgYsHyWWrZM0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D39606A322;
	Wed,  2 Dec 2026 03:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz3t1796182165t4b90c879
X-QQ-Originating-IP: +m/nJg0rwL0uwQeeBvol1FzXPQfNCIsPScV8E+7tc34=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:29:23 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14203401127855007062
EX-QQ-RecipientCnt: 6
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: Re: [PATCH] cgroup: Publish css ID after online_css() succeeds in css_create()
Date: Wed, 02 Dec 2026 12:29:23 +0900
Message-ID: <B08008C8D9F1A301+1796182163.53519-reply-cgroup-huxinyao@kylinsec.com.cn>
In-Reply-To: <d9264c1dcd5bdd55b693a050aeea1b33@kernel.org>
References: <25ABE1D5225B64B1+1796116222.35099.6566-huxinyao@kylinsec.com.cn> <d9264c1dcd5bdd55b693a050aeea1b33@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NWujniBqiFoNjlT4aphcVEK/iMDlET+jRiZuBTNm05VdaWl07numViyN
	e1PTHOkOwXev9vBZeGWLb+sbH8WheBshKXhB/TM0Pev4Up0FXHXV0YND40W19qqs6S6Btm6
	Zf1/AhbsKPstyx0R0uC+wsYnbqNcp3iTYiIsVtUE+Rx2aBPhDzVRIKLUCRPMZ31bl9xdeid
	k+A+TaRsam9mlz1iIqf3jAAfLqv9hPTJxLngM8nB3gXPhQJPYKG+Bk/D91uEX7SWVes6pRv
	HiJm9JKXmZx2m4JK9gaupmqLkFp/TQjlLR3xsjaf3KSSB+/Zsdkpog+RoN2bQI46VO0R2zZ
	AOpMeEpujAmZYYTP4Oc1RcTeQ49yb28AyvSYx0AuFyZHBZzYJxSeVdlDcap0Gtlob81q+9Z
	CCNIuPRrumyG3rLjEiF6KiYkn3653Pgxbc2/YVEdtOeamHD7trRTZ1tMuwfGxv/KWo85OKA
	xVwdp8ed+zSXGM0Yi7AzsSRCuAtKVDs6EmoxFJi/d7tf7K47E6a0vHptUwOVDVUl58siakp
	bpLS3DpbnUG8Tbe/rlwBoobN8Ven29AmXxUXsfvqsLlh+osbZUZK4ydMefQnnJ6K1XFcB8g
	zO6EOl7tjAyGXM313b/Tk+KWpzsyUqp5l0p0Yl14hX1fGakmOZbQRDikBr6I2XtfVMcoj9M
	EqdhArqhBMskqErSzDL5Ictwbn29jmpNY8QsiTwqZl/Tl2rIBEJwWJJuGLWR/KREm4NapJE
	DUehsgspvHB98oe2eodVMVXnsLH9v/Z63uH7iTJfEk5HA6/4e891275OhljANIJlGejDIfH
	jXHImz6qjecPCIT+cUMMr3NCr9DS079ne6071/DZLbVPFZxEOaj5b8Gp95FC++6LaKDAdDF
	SiTedewUA+praLiP5Joh6QKdlGSyNbwg5Y8gjBCmnVhjdtPKsa+beV3/AIUMgUOk0BPSBOC
	d+DtMvWk7VVzTWA2vlvwgyggYqpnKiQA1EuN+Ek4J4B3TKGhEHv+ATAAzDiFIw+GABQO1o9
	ntCEsGEgEe4i+vfU41E6Zr/v+gZwIU1hysGympdA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Hello, Tejun.

On Tue, Dec 01, 2026 at 04:15:12AM -1000, Tejun Heo wrote:
> The ordering is intentional. A css should become visible to iteration and
> ID lookups before it goes online and stay visible while it's online. With
> this change, a css which is already online can't be found by its ID for a
> while.
>
> This means that both iteration and ID lookups can yield a css which isn't
> online, and the users need to be able to handle that. AFAICS, the problem
> here is that the failure path of css_create() frees the css without
> honoring its refcnt. Maybe the failure path should honor the refcnt like
> the regular destruction path does?

Thank you for the explanation. That makes complete sense.

In css_create(), keeping cgroup_idr_replace() before online_css() and
calling percpu_ref_kill(&css->refcnt) directly when online_css() fails
routes teardown through css_release_work_fn() -> css_free_rwork_fn(),
which honors active references while unlinking css->sibling with
CSS_RELEASED set and clearing the ss->css_idr slot.

One subtlety on that path is that a failed css from css_create() was
never online and never passed through kill_css():
- Calling ss->css_released() unconditionally would crash subsystems whose
  ->css_online() failed partway through (e.g., cpu_cgroup_css_online()
  failing before sched_online_group() initializes tg->list).
- Decrementing nr_dying_subsys unconditionally would underflow cgrp and
  all ancestors.

Guarding css_rstat_flush(), ss->css_released(), and the nr_dying_subsys
decrements in css_release_work_fn() with (css->flags & CSS_DYING) avoids
both issues while keeping CSS_RELEASED list removal and css_idr cleanup
intact.

I tested this approach in QEMU with CONFIG_KASAN=y,
CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_LIST=y, and CONFIG_FAILSLAB=y
injecting -ENOMEM into mem_cgroup_css_online() under concurrent
cgroup.stat reads and confirmed nr_dying_subsys remains 0 with no warnings.

I am sending [PATCH v2] separately with your Suggested-by.

Thanks,
Hu Xinyao
