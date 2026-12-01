Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116263;
	b=RIeiI52i2Hnj1Qtj1wLlGOHXoN63Er2B5opeI04GkBgcSpcUVRx/pghhDhV3syO95Qrl
	 azzT4gQp5MiFxMXU4jfJCwaf1kbLabhEZcdgUQ/6ip3iF9NC4yeELnSDkpodqlxQbgOYm
	 /MHtBpw/5+zsM0QeVda38f0WAJeFH8YQrVII+m729YEWUAkOaUgjVlTx5fbvmc/HicOFy
	 +7/dtT7cS7P4LF6DAPoH90mSOJByWCNjnzOIJcNBuxC2Qo8Aw2dhTddc4URuDfn9h9wbG
	 fhctrBw8Ao/lVG2siH1hJUmNg1pRoXaUj5glvBVzvbBxHfk1YAfosaCbq53WhIcVKcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116263;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Kxi7oImYs8/ku/9/Agpi/yuhIaseBPpTu53+m83Y4Ng=;
	b=4vLMaXYhmX1zakdjwU7JKCuzyyGX9T7lrEnUs5BC6BMKxYinoNqUMT/t9lo/Idhuu1hE
	 FCcayltkKMykEZCDSpzJsGStwN65tSEgfYbAhqvlMTaFi3x5KKfil3lq1hAmOS1X4sY/F
	 zCBE2Me0uFChy3mjNycRpuUF1hgQUk4kWAdJJCFhkaxMz/+fABTMt3L/fGS4l1lGduBAr
	 wRLhLatPEx1miX7DNFtp0OH8RDgJOpJLUlDL2QtR4eyvqdUmfZOVkCjbMPE04/cDHwoKu
	 h1Zw0cgOXFLCN4hjsBJMO12lu3h+fxXUp4vgZF9hL3YOHvo93D7t+Dxs8ofXIBK4lPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431BB606A31A;
	Tue,  1 Dec 2026 09:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz7t1796116224t8d9d8d18
X-QQ-Originating-IP: f9eo+ywWTLfmQo+O+DZHvdd53FpxvdbRmDMX2uT+Rew=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 17:10:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2848253699090194370
EX-QQ-RecipientCnt: 6
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: [PATCH] cgroup: Publish css ID after online_css() succeeds in css_create()
Date: Tue, 01 Dec 2026 18:10:22 +0900
Message-ID: <25ABE1D5225B64B1+1796116222.35099.6566-huxinyao@kylinsec.com.cn>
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
X-QQ-XMAILINFO: NUTz4BkILuKLLF17Q0oGHZBbVIhtUY8yogNDadkxaGWNqIo5Aflfn3MZ
	MwQZR9AbcJxqlYoPny/tXMZM5pm3nP2ruK0gy1vGPFVZv5uMIEBAIiBAV3PEqg9GR0lQVEj
	/JYam0r/LU8fx69AoxRuBWkEd/y1i/1QV8iK0nASZVYYjz/20ZWqJYoksaaxfjMt9UbXXjC
	J67VgYuRD88VR4+pNxk/y7eHIgsJ03pHSzs6pB436cNEl7cZF49pO8b1hNJplO7ln37OeWu
	8Ke6hX/EjMM2Lxzif/IRH24Kzk6+KRB66eBOgclKPPvVo3aaqIdiE48ICN/vt3CYPfpQSSO
	V0ZVvHz3jQbxzDrn0NEeOi091LktOzJ94XQN0yS10XONPZyKQA6caZEeYb0fVOs/uKnTywJ
	6fmcIGDrgH7i4gwSdMI2bqFe8h+jxk+Mn9obCydiO+a2F4o95dSt+uIuangQdth9FWVJ8cE
	E78UCWGfXezvGJlSVJxBUoyfxARGfgyj1/dl2CyNW/RVeThkXA/EeYxRqZvrtB3y5oANIcB
	TU8Xx7kq3QuFyJwBxEZM2MfLxZxTI3mwCsXZi2nvCJaT3gsbCukax5gOsalPbj/JePCAn9B
	q52PUKjkrKvgNHiAWzlAeHRyUMa2PN8D6sL/ufLG+ITk8gDRHwmKGVAQTXiktplOzGBwD24
	4YxqHPyUhKrwkrTi8PM0uNSXAs4W4nhvwuN4TxtIfr/F9s2cYBXzxwqxJL9yL6nebSxzjS6
	nJd9/YESeu8jpl6MPaOE5reDUaupjpZfI6hXjWRU2Gh6AA4yp60v/8XQ4KI6RDd2yyyC7e7
	7jXWNGDEtq8znOSCge9PgV9w4XH+QRNLIlG7KvqskxIX4UKmDXzpwttbVGLRVZJB7qXS9JA
	fynzhRVR+YixDujycP5A4Ji275ZRLF7IXS4lxtuepvMDX02YpXrNgOfKs7Orj9WQ9qzs83p
	VA6cnYbA9JvBftFhBp4O+JsGYi6onshav+YX9exIk8azoqKmFlKl099UYA1HsrSJXE47ZrP
	2dQKOHrul7oIWRebwW
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

In css_create(), cgroup_idr_replace(&ss->css_idr, css, css->id)
publishes the new css pointer into ss->css_idr before online_css(css)
is called.

Commit b00c52dae6d9 ("cgroup: remove redundant cleanup in css_create")
removed cgroup_idr_remove() and percpu_ref_exit() from err_list_del so
css_free_rwork_fn() would not remove css->id twice. However, when
online_css(css) fails, that leaves the live css pointer published in
ss->css_idr with an active percpu_ref until css_free_rwork_fn() runs
after an RCU grace period. Concurrent ID-based lookups that use
css_from_id() + css_tryget(), such as cgroup_writeback_by_id(), can
acquire a reference to the never-onlined css while css_free_rwork_fn()
exits its percpu_ref and frees css via ss->css_free().

None of the subsystem ->css_online() callbacks look up the new css via
ss->css_idr, and css->id itself is already assigned by
cgroup_idr_alloc(). Move cgroup_idr_replace(&ss->css_idr, css, css->id)
to after online_css(css) succeeds so a failed css_create() keeps the
IDR slot as NULL until css_free_rwork_fn() removes the ID reservation.

Tested the online_css() -ENOMEM unwind path in QEMU with
CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y, and CONFIG_FAILSLAB=y injecting
allocation failures in mem_cgroup_css_online() during cgroup mkdir.

Fixes: b00c52dae6d9 ("cgroup: remove redundant cleanup in css_create")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 kernel/cgroup/cgroup.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e7..9af266b 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5978,12 +5978,13 @@ static struct cgroup_subsys_state *css_create(struct cgroup *cgrp,
 
 	/* @css is ready to be brought online now, make it visible */
 	list_add_tail_rcu(&css->sibling, &parent_css->children);
-	cgroup_idr_replace(&ss->css_idr, css, css->id);
 
 	err = online_css(css);
 	if (err)
 		goto err_list_del;
 
+	cgroup_idr_replace(&ss->css_idr, css, css->id);
+
 	return css;
 
 err_list_del:
-- 
2.43.0
