Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798783970;
	b=fARVqI+x08VUevWdUPFSEaCx8MXSerDwhnYGTJpuzZvty3y2+/XLEfda4b9Kyllsxr8J
	 wp7kgQPz+TQMBobmRu6bg16+HeVuD3R3Sg24eBZWkZZsfvm3OFe9yT+ipujjVX55ysHxz
	 HR0BqRd/imVlKAxgNdmrio402fyFnPFtqzzNSD4hVt1RMDdrMGe4gHnV6lQV3i24fE6o8
	 ZJgvWzxqLnJwFLL1mR6HmVTkZYJf8egXpoU/O1gQFRRQShcow4lu4WnWx9e0QbplV7Jh6
	 e72F9bUJjIdwElJfyE67bkBwmbOup6jTIrq/vyi0xZRYTuwf8WNPpUjP5oMvSEUjC3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/Dnr4mRXPOcBpWrj96329onOX93D0msd4g+e+GR+9k=;
	b=uCW3DC0a3zrPZ9Od3HEok6G0LMk6S5CLs2Ctf/SYD/lCv1hwyFJmzDxrubH57eJkK/IG
	 CzOOpYeV106tZFw5YTxNLhLwmb4zhG+4dIZYF879q+pMyFDoYskv6lU993FeiSG4tLxlI
	 iEi9Lbo8Q6HqWZGP9zkMemrcOZRxLETyT3oQ8Rg1NaerdoK1ud1wD7kw3BG8JwWPbWJZ2
	 OfWYsXTX0twT+jpOkpjFmNogeWHTaBEhCpyA5T77OjRVy/fG6mGbyP5UsAG/T6N2Kr5J3
	 ZdZ67hMbu81XtKaBZMltOvc1xxdsPaF7GmpvqafXRVz061NyEIj5ZQ0K+FIt75iQObw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoT9RyyR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DD4606A31F;
	Fri,  1 Jan 2027 06:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoT9RyyR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798783970;
	b=C+P9XdBClT0JscFtByycbGLN2fqQrSn9HN8pxPAP1P6HHYvc16bNdnaS0w6Ej45KSdR6
	 HEmfhox0HDNo23schmPBxPaoxm+3hLwpDxBOD44IHkebUaa3ylJ3Gmx+kKGXUmevaCs6l
	 ajX+uHTiY5FGt9H8CqvxjJsC7Qp/POLuN9+LdXaRHVLTkjNEcAffzw84NtWSqd9nlNP7p
	 afte0TEC54KvaLZxxvTjDkUr7qlh+grrDQ9qVGArkucUNYk8ZL7IawDqJC2cOnv7HBqcI
	 /RcmV+QYzb+oSHjQ60q5A88ZIwmHUkhYabQj/DYPijS38ILlp16QnhDv+9rDE6zK6Hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798783970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/Dnr4mRXPOcBpWrj96329onOX93D0msd4g+e+GR+9k=;
	b=NKbMusKiCaO8yTQLAA5Wv/3B26pc+DoTKX3Rb4i0RR3ZWI4ieT0g8memMM0X7S1J4TgR
	 bT63alNmNaUNw9sUMclkuJYRgW+9+/5W6B00W9PWHBHxTFuWHY+Jy0jE1sFGEWZl717C7
	 vPlrWR9MUk2HlGcj+mT4o0ERq2YZdyILsSZKv3kJaAn9xa4jmZDaDha+fkBDp9Gm41Pgk
	 38ClfbrFxLebuk68HaMeZdElwurtMrjo+/BfGEoEwFKv2rIyXlk5QqQCIVwmlDI6tNBLT
	 oLIyHO6DD+IquCu7Z2EuC1dh2f4j+OKoXy39jr8vvBU/HYwXsaQgu5NA0PB7dQ0ppJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80E881F000CA;
	Fri,  1 Jan 2027 06:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783969;
	bh=Y/Dnr4mRXPOcBpWrj96329onOX93D0msd4g+e+GR+9k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FoT9RyyRzJRfZqqlZwF117qWrcwkNtIXWU65Rbscfm7HyVsKRGeDxoUVcV7jaM6C3
	 Nt0O2CXhFCdfWsY91grPMUh6D4NGycsu6QMkiHOfZ4ftO4h1cfUlTLqpmlj1KgTgb8
	 Hv/RLIC7bNGtl216v35uaFiapFQ2aXD8RMdDRzMRj3Ip9iH4tvcUYbxrTj+ewwMfT0
	 Ibl7KoblLRDNb1TQqFWF1HugBtLUKvGvMA67VWfkkdnHe2aEcY3jdUgtMXuuUtHXd/
	 qFmBCI0I2UfD6K9Y/AeywCTUzmRJEdWKJRuYjT8pCDbVJt72Q6V9ZZ+xHwhYjxT80j
	 nrmN8iZD2WEVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE9B054FDE;
	Fri,  1 Jan 2027 06:12:48 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 11:42:47 +0530
Subject: [PATCH] cgroup/dmem: Respect protection if only the root cgroup is
 shared
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-gift-61-0101-113931-v1-1-c70e2a329dc1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ5EMBCA4VeROe8kHd0QXkX2YHQwDkiLSBrvr
 svxO/x/hCBeJUCdRfByaNBlTqBPBt3YzoOgumTITV4aMoSD9hsWhA+IbGUJmSourTC7r4NUrl5
 6PZ9r83sddp6k2/4ruK4bNl9Jk3cAAAA=
X-Change-ID: 20270101-gift-61-0101-113931-b19b73ebbd4d
To: Maarten Lankhorst <dev@lankhorst.se>, 
 Maxime Ripard <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798783967; l=1742;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=VgAvhbCt+b3tIh6yYz3XoTGk3VSPfkUsbHdz63z6a0U=;
 b=XDsg7+W26UpkJw1uNCw0okynrO5uCesRvz53TASllHAZIYlq649HuEWt04+pX/B/YHttk5kzD
 zyX5hMIcQz7DIMKY8KiVKuyKhSdLoMa55tpwNROArh097SqeFONlHlj
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Reply-To: learn.rahul.rai@gmail.com
Content-Transfer-Encoding: 7bit

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

dmem_cgroup_state_evict_valuable() ignores dmem.min and dmem.low if the
limit pool belongs to the root cgroup. Since commit 3d33e9c726d6 ("drm/ttm:
Use common ancestor of evictor and evictee as limit pool") that is the case
whenever evictor and evictee are in different top-level cgroups.

On Renoir with 512M of VRAM, a cgroup with dmem.min = 384M uses 307M. After
a process in another top-level cgroup allocates 409M, it has left:

  7.0-rc4                     307M
  v7.4                        0M to 59M (3 runs)
  v7.4 with this change       307M (livepatch)

Remove the check. The code below it handles the root cgroup as well.

Found, tested and written with the help of Claude Code.

Fixes: 3d33e9c726d6 ("drm/ttm: Use common ancestor of evictor and evictee as limit pool")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
Parallel evictions can still overwrite each other's emin and elow. I have a
separate fix for that. I can also send the test program.
---
 kernel/cgroup/dmem.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/cgroup/dmem.c b/kernel/cgroup/dmem.c
index d49ed5d4a923..ad143f45da42 100644
--- a/kernel/cgroup/dmem.c
+++ b/kernel/cgroup/dmem.c
@@ -365,9 +365,6 @@ bool dmem_cgroup_state_evict_valuable(struct dmem_cgroup_pool_state *limit_pool,
 		return true;
 
 	if (limit_pool) {
-		if (!parent_dmemcs(limit_pool->cs))
-			return true;
-
 		for (pool = test_pool; pool && limit_pool != pool; pool = pool_parent(pool))
 			{}
 

---
base-commit: 956b03b2ecdd6305e204079df5d78236c049da40
change-id: 20270101-gift-61-0101-113931-b19b73ebbd4d

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


