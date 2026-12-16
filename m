Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391835;
	b=aB5Gq5Mw2PgqJQKJ2Egdqyp56S5WyakkXoPUMGdjh57hfeZz8S3/2u81e5ivP1SlE7CY
	 kHi989LCo+hgEeqqHswFuWb1G8rJfmH/TH0qMWPoFH2XHpnCdmweylWjaD3taF+OEFpYL
	 4LupfEvn95Oi49FUNXHl8sp9yevN2H46Q9e6nQyGwHLWwNekVcV6wSS0ErEkLViRI7pGp
	 NhRaGe3UqUwBtmKUS04TarEc6vbY2hQhpQhDs/5eNBRPgYoGPhezanP0l3ZAUWT3aNAEK
	 0v5KZTka3cxBe4jW49lC5pxry62DEvmmIVB82kjOhyaoENfiUi4bNPwbTWl384EHI5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
	b=DfFGsXXenckDu/vJ/auXwMLfSXTrBeNYIMZoaLYREniMTESrlAqZ7pBgp1HYFDLabXty
	 cVneKOZmIN45YY4B+Q2L1FQsqbMT09dot9a0XR2cOVljtGO0g92EjTDtv10LVDOe2ID8c
	 TdugiFOqwpHd+qEWrzwH6ZOHUrlebnWUCglEazs3P2C94Th9sYNZcJ90UH/K6u4jGB2f0
	 Z018IBZczqRkcq2fUiRf6UsgD9gpJAYnRIqlgebdu0+Y9dWbxNSms9H+9rCN4dodm/BjA
	 ljuKlnZReWN4oml8+f09jS37AFoaM9QKuCmYahfLpsgO6OxOJV19HSyr2eX2lAvFp2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F21606A322
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so146343a91.1
        for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 19:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391834; cv=none;
        d=google.com; s=arc-20260327;
        b=Vt1vkrVTa75KYqF11DujsruzQkyPeHZGI1e7TOwajbBCq0RaJAC4MqyuN70TRZ2Fyf
         ZWFW7dVqJzYOK9Igz/MjVFDKaqiJfQoqDRIw0+hIl1x1zj8BXf4uCk8+m4xMnAqrOOsS
         8U+a/S1+aLQJo7PEIIbjtBexlcRAtCIxbvilf6PTSUve3ac1v415AkLhByJN6J+SzvBo
         4kOABLt2uhOKRXYP5Z5PWojzLGpJCU0CZSEwfCVtxVUOEdn77Kl/JD9ak5vqvFQsF09a
         Rajp196wwPWpC9yX3miwkg0E40purVCcgSvNV4FJZW99wVMODAAYVZDjT2Emz7myEFik
         bYXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        fh=kz/l45Q7ABFy+rmMb3uKfVuEebGzST3DtgTjhSFcjG0=;
        b=PRxJIBvp1DpY/Nou///Bsj5DnNRJCTfNPtAzgn+EnC6ZtjLZQtfLSBzBlC+blMM/5M
         3c1/P+FTFRWDNWvyrU3fCdYCbXCikUprLgvdfjry6IIb2fiT/r4APS/Bh69vMTLd+Am8
         iudNuyf76nKqT/Q8SiYrnqFcrJ+E5rBTJG9OIG2SE9BF4s7jhnd9N+eAUxgnn/MQdAHV
         FWN+NnDnk+jabeHRKLL3i9OjR4B9I5yssadFefcjR6t8wBK//6M919/jCIb7DoBUgd/k
         RiFgpIPEM5bV6LmQ4WZrcRx9s51/9aYMoDeKZznpNJH+Fh1729Fpf1r+eOroJ+mqZPTT
         CcuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391834; x=1797996634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=fPzcSO0JDTCdxVZL6Gr6Cih4LQYA6Dc8SFXEfqfPHUe2SyCcdB5Q/uQZ3xdGdmuBa7
         8n3PN2zNq2F/xKU3H62CP6hid6hdGOHESxn7A1pCQ+sFYA/mpjuF7mmerh0TeUPfoYl1
         tqq5U4xCuBEpuRovEOHVYGNs1UcbytdtwbxOVlPL/vOypawNeGHHZcGDCrbCOrVue3ub
         IOAkXp1lvEmhTXIIfN2QcyyX9F34KNGKEOxvXT/2XAzIvSqyDEof+nIivJnpNtYilb77
         DJD3btXLNAbAj7+iseipF5AaRwo7unuB6xicgrtETzg4UICudzt3lPQ9fA9NZfKvIT0o
         oAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391834; x=1797996634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=ItW5kEPkBI2CYmle/8hQ2E5onnvy8I+JZrezJypGmxJYdPhnqiixEz/z9bW/4nRnVW
         FURAzKYeDeh15RWJctx8vPUhKemJxQHeAYDt4rMeAidHJ5D2V5qLBs1YtuU+VRk2DGUD
         BglPSlDiPtujC1YAH2iIg3VX7V73kUieaiAHJ+YR+Qhwoarpe/Qp+hLw6WYPVGhfbU2K
         slc7ILc1zq0Q57PFC4EWiKhHLjSidFucx1uca6vaCcSFs/Rhv9mF0yeOfi5WhaZ4iW17
         mRf6BEqn8qS/jNZ+NGrRAv1CN4gQ5XuQ1lxMsmFLtiuHKIgGNecvnMkpGRjlzukHirLx
         2kqw==
X-Forwarded-Encrypted: i=1; AL+hErHOjOOz+k5WM3ydGJwIYY9DLwa7vquFEmXOBo7xwExTlbzfZtLU3zX+HR+1fzyzeBpMKWiJlya4@vger.kernel.org
X-Gm-Message-State: AB4q+uEaNTdrRdn1NAHoP1cStXPUsgL+VUizzpe5zdFaUAuC0cwDW6uU
	VDRgt3A2vc+l9pt2Lh1wD+p4Ng1Jtm8ENh1I2PTJDzQLMG2aVK/61zL66mk5C4BlIuB88ORVwbI
	GR2xKW49dUXIPYduma0o1K/sKTFrdj8E=
X-Gm-Gg: AZFdTZfUDm0lL4MyQiEC/H6QPmZMez2iyh8G1swHsHzX7bTtzm/Ub0vM89FGbW76Gwn
	OyGeQSosVUI8eKHWOx8zIMMeSaqr7vl5mJ17l07Mb4Jeawq1LbPjd/lhX08wtd/FEF6gr6jAkT7
	pBZjagB4GFupZAa6kaAyz1TByY/4PyYi87xP6/kppgt+5LeIEZxVQmPkfzHcWDvK4iYnS5cjDS2
	gTMba+kH3GG2DgDtxXqHhDqyg5MgRSqRCO1mHetQxkp2Bj+st4n7A4EAzxtdXAsL/k935qYpPno
	fS5h86+D+XrLedgKlU0Z+otSuZt0mRfZR4b0Sgu0c6+Wuvq2wOwecGHvBjaIdW3VvsabwV/xnx0
	oINELKGkAyJw4JuRUR2MtagAKwT2Msbx5MQ3Bw6O4lngg7G2LxnTsUr3AoPr1yCUcngA=
X-Received: by 2002:a05:6a21:e113:b0:428:53d7:1233 with SMTP id
 adf61e73a8af0-428614b2350mr955046637.74.1797391834452; Tue, 15 Dec 2026
 19:30:34 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com> <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
In-Reply-To: <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
From: Pavee <pavee.zheng@gmail.com>
Date: Wed, 16 Dec 2026 11:30:23 +0800
X-Gm-Features: Aa3M54oLfQDhNlkqMHBEHvXjlm1aCos9kgavLDAqcglN5RliuoweCQBCRKnkZkM
Message-ID: <CA+razEM8aBaEDTk-rt9J3FCSkrV9gfHVNgMCxppiJkZtZBjaNw@mail.gmail.com>
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	Baokun Li <libaokun@linux.alibaba.com>, Liz Fong-Jones <lizf@honeycomb.io>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 00:03:23 +0100, Christian Brauner wrote:
> Suggested fix from Jan folded in.
>
> ---
>
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.

Thanks for folding in Jan's idea and applying this -- looks great!

One quick thing on the Fixes tag: Sashiko has a good point that the
root-wb UAF goes back to e1b849cfa6b6 (v6.18), where
process_inode_switch_wbs() drops isw_nr_in_flight before
inode_switch_wbs_work_fn() finishes (letting umount skip
flush_workqueue(isw_wq) while wb_get() is a no-op on the root wb).

Mind updating it to:

  Fixes: e1b849cfa6b6 ("writeback: Avoid contention on wb->list_lock
when switching inodes")

so v6.18+ gets it too? Happy to send a v2 if you'd like the commit
message updated as well.

Thanks!
Pavee
