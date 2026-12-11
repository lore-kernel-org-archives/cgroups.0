Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005995;
	b=cxkaGDOJFpNwQv81Hv3UYcCBEGF9/0WoekHqcin8wxeEdtROnNjn6xGM2u5R0Ki1xkmo
	 aH7syef6XcYrU7CNl1bykXR8LS7IZbThGfTQAch3cdUYF7lwpW+j1tGvukiz4dQX0MhNt
	 2+WTLHRy/QL/8TL8IkRjrM1+Ct8HLAuElK6cEeKIKO56K4U5HTOqofcMyLSE4J8e+L1b0
	 5ylPVtkLvzEuEg+Fkrl12kw+zMcd6ZWAFPIO0NZx2Lf+9+/elBPXwi47HQkAlQeZhPl+K
	 XdBXFXi5eekX2RcERm7dbFhJtqR4tELniNBKglCH7J1O7HWHslQGraBDcPjKBHDa5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005995;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=mb3n4ReS6VsBSan+H9CSnoiqGdEI1NVNhjaF5xxQH0A=;
	b=ZY9KjMCSzzpfPfDcHOWKuBT0tPrHWmFkJD62leIaca1sgHx9cW2i+LBK4FFUhwp61ceV
	 BvwR/vPsuwQAqoe0MiIm2SxYbrOwE2fRnYemXbo8hr4Kdz4tNnVDVusuA3eK8AEJvw+Is
	 KzoIkAHPKsjn+Xk5fP4YCKvDpTo0lLPbI2VI5V/AEE6PRjg+BLI3JwiA5/OpOVIXCHg5l
	 1RUclpBqFUYhKJ53U7XiOmoKI7T67hth/oi/DeYw0K7uDWlKLpTvkGjCFRPj6blDL4P9b
	 5y5Len9ug0qW/8oMHo2LPvoZGCFvSVNrWwXzPzCrr6YroeWSEYPLSHBOT0V4nZX9psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=IGMYMeEl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2yHyiYoJ;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096FC606A32F
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096FC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=IGMYMeEl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2yHyiYoJ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 712701301F82
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 11:19:54 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:19:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797005993; x=1797009593; bh=mb
	3n4ReS6VsBSan+H9CSnoiqGdEI1NVNhjaF5xxQH0A=; b=IGMYMeElKSIyBUJF1G
	0kKR6qF5OFKRAGxMoeqW3G3Mm3LcVZKanjhrjwMSzoEQm/afLqjx+nV11MdlUyCl
	UC//CGFnYoxeIv1gdAECXFf5Me++kLmuixg9tdOzQG7290m3BgN/9y2c+BPFmc0b
	lLl+0ynwFhCnVxqztbZQ4rQl6gbu9Bs6o+LnHPxrTh+tJp3p/98apE/bYZ7qvdAr
	IIaOhaIVBKBa/QYw1lqvo8qjWw9J22ijHL79mS94bV4XDZ+p1hycCm+UVp+TOBum
	VyK6vWMvkRAl9TUBb86MIzb/eH/wgfKHYm7UfAv59WBRcCd9MWw0eTgcKX4NBhco
	ipyw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797005993; x=1797009593; bh=mb3n4ReS6VsBSan+H9CSnoiqGdEI
	1NVNhjaF5xxQH0A=; b=2yHyiYoJBGjiRQo+RQli4pv7UjhSmnIMbnCWfKm+mRQh
	dW3Y5XnC3IM8L4AIOaHO1JM3qH9XxFaJSa9gMdLmykQYmAkgzNHPvWEwIymEeSZL
	UAbKn4uSGMGz0xHTcvhUwAmGsGT2bfRhpu2opYBQ5euTUMvppqj4LkjecV5LWpcS
	LxdPpXjH8bzOy/FlZDBk/F/lEd/F0wDtr3wNP7TLYrbyHgl4OBoY0mnYxbPleSy7
	nKWiw2uyn+IJvo+2JMrrtKqm5kC6S5jabYSRyVTmsPYmyKn4s1Clp0FoUlff6mDi
	iG3cZ4tcvVnyC4RtIEz7cbIpSf/zTrnk6Pf02WH1ug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005993; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGNncm91cHNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:aNTchr5jujYRr0cIPXjJv4cDAZljPP7T9+caHAdpfPuhhHv
	GmIMvKYWN5iPHwy0O3hjqkeeWfij2FI0Yd28SGF31FLGpbt5Bjo2eXi/os4LSRUB
	leM2TTL/X8WAG1GveCovEE/EDec22wn62YElTLVPKmAf0FDOPTaWJc/e/9CGSoGD
	yGsKBx57mJVHquz6u8322Mw08JyaHjgueEUHuGhubz3yd11nBW6tHltli0UjXkRo
	mBWJ4Ooek18FmfTqq8VqayPCWA1TNYqsTTg12rMdgibcs3xy0AvQv3VpUmUzZcVA
	ALDPUQ5gpuQf1ZzT91SLaZRSGzUrT0x0OGvmtoA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:DsJW8j1D99ZwJ4QhDylUa1Z3Zlp4syWADO7EnH/j7E8=:e3IAhciR62O+fyGn9OJGh++ou8/WMrLD0EjJHEpIdO8=;
X-ME-Sender: <xms:qSIca74rJJ_gO_n8fanozLQOVAYk6xdx0nBO-ZVAbMa9Q3rYllYOgg>
    <xme:qSIca7snajQGXQxWE0yVueuIFJZNuZg-M2UE8TuJKBTmMSJ4yGWA0b60Hsdf8UmMI
    FVOY870QVmkz_eJFFDLDAVQRpDAePfBSXBVjXFM7V29ReQ2tQ9neRVr>
X-ME-Proxy-Cause: dmFkZTGB6qmlS/iAUuriVL2j8NXtlaI1AFfUh73G10kq1VAl2u5wGPXJRy/X6RwQ+Cf9eU
    oDhuobhDfmRkbB3kZ4dfteW1uubuJ8T/U8iQFqM8DL2Qk6EpZwsl4S9aBHW9DfN8QA+3yQ
    dUHF9vpqBH1VXO5euch9o1da9S94Zrz0q7c9ZCGaCm3LZb/sJ4Kc57mrAARyoCxuMmg2/X
    LEzpv0FSyiEJdQYA+j06uH5O2LoMmIV6rItJFNhXTPiBUk+iFJ46WnSR/OjWSIHbH3ooJK
    CZg9mFXIfiXvnWvrfMgGBcL5whgkYh/3USmdhYQzGIMuWuX+b8mgxPg31oweMwZPB9eVVd
    mElzjcZhq5Mgzyefkdv8M57pX3Nk6FZiADJN32XEZlctGj58eGQgrGjEBk+ewxIt8uvK+v
    RErmcRTPa2//cVLvSxSv17RrcwPIE3yKf5hACNfEJXKuFwRuTaaLqmP9fj6POqhOV6ZCMO
    lt70IvU8ZSRprsYCmzwN1oxFVYq95v+cwfcIjuU5J2Y3Bodz0VrHCAvT3RRzB25J0U1FPa
    JU/3BDHEW7A6zbpn3BNO4/Jh9XieBxgJ9TxAR749zA2wY5KpJZ3bThnZDgXD6/tjh/i3cT
    A59g6u0ycLA9PTTKl7m3Lh7ugDzd2vh05VyClqJHZki5DeLgkv9QDrGFKSqQ
X-ME-Proxy: <xmx:qSIcaxzjHCYxdA8RTbbOzMjw4-hWDbXnBn54iZYsbm1lI-yIAjV0KQ>
    <xmx:qSIcax9J12ILu5f4wRyQ_bSbnlmtMr9VMORjRk5Yi0UuXWN8Zi1_iA>
    <xmx:qSIca5jQpBPK6jFHG5bGWgUjN5J0f6nQVl-Ov-vx72Vd697k66Rzag>
    <xmx:qSIca4HAAt_7aM1KjqynhsPtgp-ChyO8JcyprLOevAWnPhQpJPvwVg>
    <xmx:qSIca16TbTrI9-NpPp2dcdFbs0GSl_eLQoryomSGQUcYu_WSLamAuqEd>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7A090B6006E; Fri, 11 Dec 2026 11:19:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Az5FsSUsKCKw
Date: Fri, 11 Dec 2026 11:19:33 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Jens Axboe" <axboe@kernel.dk>
Cc: "Tejun Heo" <tj@kernel.org>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, nbd@other.debian.org, linux-kernel@vger.kernel.org
Message-Id: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
Subject: [PATCH] MAINTAINERS: update my email address
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

I use josef@bacik.io for upstream work now.  Change the entries for NBD and
the block I/O controller, and map my old addresses to it.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 .mailmap    | 6 ++++++
 MAINTAINERS | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 21af998382714..29eae1bfe0a4d 100644
--- a/.mailmap
+++ b/.mailmap
@@ -497,6 +497,12 @@ Jonas Gorski <jonas.gorski@gmail.com> <jogo@openwrt.org>
 Jonathan Cameron <jic23@kernel.org> <jonathan.cameron@huawei.com>
 Jordan Crouse <jordan@cosmicpenguin.net> <jcrouse@codeaurora.org>
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com> <jorge.ramirez-ortiz@linaro.org>
+Josef Bacik <josef@bacik.io> <jbacik@fb.com>
+Josef Bacik <josef@bacik.io> <jbacik@fusionio.com>
+Josef Bacik <josef@bacik.io> <jbacik@redhat.com>
+Josef Bacik <josef@bacik.io> <josef@redhat.com>
+Josef Bacik <josef@bacik.io> <josef@toxicpanda.com>
+Josef Bacik <josef@bacik.io> <jwhiter@redhat.com>
 <josh@joshtriplett.org> <josh@freedesktop.org>
 <josh@joshtriplett.org> <josh@kernel.org>
 <josh@joshtriplett.org> <josht@linux.vnet.ibm.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 9b8568961409c..aef65a6740ef7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6822,7 +6822,7 @@ F:	tools/testing/selftests/cgroup/
 
 CONTROL GROUP - BLOCK IO CONTROLLER (BLKIO)
 M:	Tejun Heo <tj@kernel.org>
-M:	Josef Bacik <josef@toxicpanda.com>
+M:	Josef Bacik <josef@bacik.io>
 M:	Jens Axboe <axboe@kernel.dk>
 L:	cgroups@vger.kernel.org
 L:	linux-block@vger.kernel.org
@@ -19370,7 +19370,7 @@ S:	Odd Fixes
 F:	drivers/net/ethernet/netronome/
 
 NETWORK BLOCK DEVICE (NBD)
-M:	Josef Bacik <josef@toxicpanda.com>
+M:	Josef Bacik <josef@bacik.io>
 L:	linux-block@vger.kernel.org
 L:	nbd@other.debian.org
 S:	Maintained
