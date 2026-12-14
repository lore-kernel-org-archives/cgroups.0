Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260968;
	b=shYHELjsRu/Zt46UlGOYXy1VWaVd3rJ5KIjSINw6kjlvJTrPs3i4PhuE4UrDu1LjbkWP
	 eG3ZOTIEVQ2BkWWwNR7I0cMEWs6tb7tdH5RI0ifboQbKd9NcxH5y427o/D+0Ml2KrENGE
	 PTkHiBFHlbEjet57PgCzbJ8nlJiMl6drcKmZmIaWI+5tO0iPf+6OY6ZqE278ul4KDJz/Z
	 PwgeBpj4coJfGAN0IvrmyWShxHHQgmwvHaH7SLHoqJ7Rvie+xi3j1pgIUregNVdNiQ0e2
	 57c77uymbPKkMwS+RwO/4pEMJllVO0kRFrR6vhGTlnF46UQOld87xZymbmHUy6ZqtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260968;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Rxep5/wnHVIRJ66nu38rGury7LqTbOLapiEAWqEeQEA=;
	b=vo7/02mPGwhq9mRfSXa0XQtIVz4Ng1qz/Z/zhGkrsKFuc3FcXa89ABTvep+JyFpAuLSW
	 9pBAHNVFwUIAl/15OUGvrQszfQ9Fo31+TqzGmJZzWX3vtVMu48IaON0R+eBludEv04VIL
	 UgxNXxqTkdmj9cuxh2qnRkc59g++w4P0LzH1G7yWavnmp0LvCFamn7OPaFK5ph0K490zM
	 dYR3g1TalaMs9XOI0E54wKLcrepMQ0IdUlEiBN3pcQKeNrXP7eWmLXpDwz9Tz5aIh8O03
	 jJLMTLpgYdoZLnPfhnTtNmEWdHnx1eTNuG9joGzL2b0R+SpKLIb19141Ll/4kiXih5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hUP5q6zp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PXMuGIjB;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F16606A329
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 15:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F16606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hUP5q6zp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PXMuGIjB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 8463D13802BC
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 10:09:27 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:09:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260967;
	 x=1797264567; bh=Rxep5/wnHVIRJ66nu38rGury7LqTbOLapiEAWqEeQEA=; b=
	hUP5q6zpOyH2/eQP7SOVrV1pHb+MNJeq53L349pl9HkEEDQ9nQGWng6s/QO04e4T
	pfsMLDlhmgrlcI9N2AEk6PYE3gCqbqnHbbHHdWxrO6woszUrpnZqgJ3X9AoX9/9P
	8w1Ev4MuTg50nSiNMCGxN8DaUqWgrW+rszeBhwQs2Dcjmbs3lpB9qQSvU4zqx6fp
	h+z9kPN9efG3ZZMlq54R+/wNiDmARlSygu09sEzg9uuaNBxjgPGp+AP8QIh/Bm/J
	WsN1fmnpNSF04nJDWoUpxVjYCqWBNlyKZag7Sw50MMCSS5rqiUcOGpc31G1o6QNH
	kK90IWUEUKugWMxi9YqEhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260967; x=
	1797264567; bh=Rxep5/wnHVIRJ66nu38rGury7LqTbOLapiEAWqEeQEA=; b=P
	XMuGIjBVZQE6sZxtTGjfNihXAY/Ewkc03K2JOwPx+bGW2HMSqfH2JM8a8xV4nDUx
	gIwLuVcwbq8ewvxbtCrAm7y2ULXWNqHJCdMfL8g30axNeJJ4njbq4DJE/xmWxm/R
	BMwJfSvL67HqW/zJP3o3mxYGJVV20WReYD55BZvmR2fxmsz71vUNRrfd+ZeSGvXA
	k4MSvwwQITtKcldKCpqjBxeLyLiEhopCv8D5cYYdXHVu5hBW6ChnTAzbYekXUUoy
	H3XbdlDCKO2F2eEMR+nkXKSyynphNjH6dwv7YQZtAISVrwMuqoKn9Hww9RaLW67D
	1GZSZ1/AWSdNqAkXhHjuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260967; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGNncm91cHNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:dgCTi0U8hEwg1TromKWeEzq1Lu/t+VtE0TWKf71l0Fb3qY6
	tT3EU2X/bjk6NBpUSBBXZg8rRw/CMkVHS20ikhJ7NJTKm6+gZ1cOGha7nymWjx1H
	D2CseIzZ/NZrAqgwmoO5LlxyiBUfMx6hnz91vMly71wiKfxo3orkcDzs5YoGX4Tp
	KBvrklVQ8zTk+zoyDeCCLPJrbu1i/HwpMy+bp+aD1J+QYJi+lOkUJeI7HHzudnh2
	VaMIOayjJEZUXF9AhWrZeWzPW0rIPjdWg4eFcujViF6q88ja269nRHvN1VBoN1QT
	94MhFYzHmRpkAQQT8epL7/3AzPVTcUwHg+YHr+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:v1UJXf16iWWl63oBJSA7ab6lB8v9R3gUkA3N31snkLI=:Y/S0DJ0AZ9COAgyWCCh1v8In+AWPC5HpLcoTruXla3E=;
X-ME-Sender: <xms:pgYga9Skhem0PbTgiiGz6EW8Rn7amsEeTuY1VsZ2tpYkbxdmhWB58Q>
    <xme:pgYgaxl6_CZV6MQjU8JxVRbPc_w63yVegmGBhE4Ax53M7rL2GwsBXIMHlSnNClbZ7
    WftfOUU4pXefhHciEmdQR-FMKMsafeOM5TdGXzhCJ3UKNAAFkCZzv1J>
X-ME-Proxy-Cause: dmFkZTG0O54gY9wnppdBBDpYqq4SatzyzJXA/wdAXoylWUGgZPIy6zeEth1hG0hNSMJnGo
    ag7UfMxrCwCy31GOAdjyp98Q0IcmMSs8su19/JCSRnbuPydRzRy/xRlGxvDftyshrGpBjm
    IJdepgJA69iHa84SeUWFTv9NGh/VCI5R7rxMTPou066dwHROM2jEfOc+csNRgj6GwJ72HG
    Uuhg7nCwT87YWva8mcuAvfyuRuHULdFX+uAukpjawIKYbF0paTGo3kB2fIr0twN+FaWXLq
    POJr2oi68Zz6ITN3BNDKNdyHY+gyAa2Qj+x+kwGTQZm/h3sfSFYqSEio21gkxqj/NvdqQw
    amtqAwfVVcZxOCdRWMStO9u4A2R9gT+0BCv7eNaR+ZHD3uj2FBFGLJskfA5r1at39Da7Ry
    TymWYiAo7MlrRnjhsELqX4PRM4UewPibtxyVO5ZQV1JmSck4L7bvRYP5rzWjfMZpdsMrk7
    +uYCepZVSH9jdikQOEU0sRz7uEHj3A/vYzldhT+annSJA8CPkvYf0iQjnocEJ/PMyn5D5E
    j15lbZRBtDhcID5PNKoQKcj286Blu7nHqmsz2tnIcTQeqLp5/AIQC2Srz3dP4Hd6i52Pd4
    fOZygQGAxmJZSRm0w7LTv/v/vH2Br1r7GD0BMqttGSgXroEdo2qG96Xe1p0w
X-ME-Proxy: <xmx:pgYgaywH1F2im378roF_CaYX1nx3A88Qm38HLc9R5Z0CazuloSPxyw>
    <xmx:pgYga618FK5ktiR3ZwMFA7JtjqMlDFNb_CLh2SiEBqPm9tu6CFUdQA>
    <xmx:pgYga4y83u_zGn427Ij-qL0-7YQZMHQgqb6RUGFQUPbP52wpl8oBgQ>
    <xmx:pgYga_UQwahQRn3eIa875Ouvmgx6L7pM7VgA8kGsuFhEhlupb4MLaQ>
    <xmx:pwYga598e7YMUYDLAwWqDN8bl-FF-zkCjj5J_8m775ZuXOvfinb8eV0w>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B2A46B6006E; Mon, 14 Dec 2026 10:09:26 -0500 (EST)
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
X-ThreadId: ADcpvUhEHsAR
Date: Mon, 14 Dec 2026 10:09:05 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Tianyi Chen" <hi@tychen.cc>
Cc: "Tejun Heo" <tj@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Yu Kuai" <yukuai@fygo.io>, "Johannes Weiner" <hannes@cmpxchg.org>,
 "Michal Koutny" <mkoutny@suse.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1797253739.37b34fe219c12145@bacik.io>
In-Reply-To: <179709717143.803298.3902246217040384168@tychen.cc>
References: <20261201163652.467289-1-hi@tychen.cc>
 <179709717143.803298.3902246217040384168@tychen.cc>
Subject: Re: blk-throttle: does io.max bound metadata writes over time?
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 13, 2026 at 02:39:31AM +0900, Tianyi Chen wrote:
> It looks like tg_update_slice() resets io_disp[WRITE] once the
> slice expires with no writes queued. Is that where we expect the
> payback for those metadata writes to stop?

I don't think that's on purpose.  With wbps we extend the slice for as long
as it takes to pay off what we let through, but with wiops
tg_within_iops_limit() only adds 100ms or so.

There's no long-term guarantee either way.  Only later writes pay for the
metadata, so if a group does nothing else we never hold it back.  We can't
make the metadata itself wait, that would stall everybody who needs the
journal.  But we could make the task wait on its way back to user space,
like iocost and iolatency do.  Thanks,

Josef
