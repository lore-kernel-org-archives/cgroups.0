Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842128;
	b=tm+WlQt64p+p4SSFWXEIHZ3CqSx6gohu8Qw1ksh73htcCiBSKJLjwSEereN4NSMTs5Zj
	 CIdOdFB15VZG+BsU6a+Nb1rLbX6QWJ4KHwxpvQ2L4LrfaGhHBQ8kEvcdlL9Q7mOMclK4v
	 7KM2xMoh8JWLvwF4If3kZBr2O9GzvcmgtNcPel2N2FZawmTzGtj3gHEK/yXjmFV/A8Cgm
	 IyeREmNAvYEDdx08jCeq5oo/T9v9avGWBV+7MhFj0lTEbfZItimbGB5Ml19XSsb6JjbUg
	 9UTF73znur/lwU50WJSdBrZt9AuZZd8zkJZqxoQIqRi2ZPTWTtIcGeC8/z7aSEzoyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842128;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=M67lfgGl2Xk3nYT1xVNGeiPEi/FjIF4AXSAC/uYdiCY=;
	b=E9A6+q1uRtsDfas6IyZbzrXIFn8Y86oU/iYgT1avMmOYNljoV48L5U5IlKTBTubkLk82
	 ir8nGGI/BF7nTJXPi2ZR7wRqtNNh2uw3aQCTSPEojLrKQdda98yLnuFfzQYPsZBLOloQf
	 kN3xGTv/HdTKOxkQHO10sWza4WB283kV9Jg/sw3Ebj34lv+vQIjLUROe7LJRnYAUdzBvS
	 NbiNuwqdXPeY3fgzI+O++nCksptsbq/2erz0ZO4uO0aPaOsn/63ng0I+iiQjH6j+ZBba3
	 rbt5ytWwUNain9qVxNitL229471oUqvGZPfvW4PtRiMD2HnRWXUEerNVY+K44cR6dGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Qq4c5M/q";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02538606A31A
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02538606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qq4c5M/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796842126;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=M67lfgGl2Xk3nYT1xVNGeiPEi/FjIF4AXSAC/uYdiCY=;
	b=Qq4c5M/qbofHauAwZVgOd38P9MzO0SCdxlxkIn0nhe5M2sOJKdvRQKdzIGLqE+VEH0vVJV
	MrRzbxe64+8Ew5OpOfxISKiTC/ulByNBEzfcbrmqchFlZLp89uVtipKWjTV/nILHkA1Esr
	Fe37GRHlqf4k0/nm305M8NRFd11pMdA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-SqtUcFyEMtym80IAGpFDWQ-1; Wed,
 9 Dec 2026 18:48:42 +0000
X-MC-Unique: SqtUcFyEMtym80IAGpFDWQ-1
X-Mimecast-MFC-AGG-ID: SqtUcFyEMtym80IAGpFDWQ_1796842121
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E97591845531;
	Wed,  9 Dec 2026 18:48:40 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id A40781803A7A;
	Wed,  9 Dec 2026 18:48:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 19:48:40 +0100 (CET)
Date: Wed, 9 Dec 2026 19:48:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <axmihekpNhK4km9t@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
 <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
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
In-Reply-To: <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/09, Paul E. McKenney wrote:
>
> On Wed, Dec 09, 2026 at 04:17:16PM +0100, Oleg Nesterov wrote:
> > Add list_next_entry_circular_rcu(), an RCU-safe version of
> > list_next_entry_circular(). The next patch will add a user.
> >
> > Signed-off-by: Oleg Nesterov <oleg@redhat.com>
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Thanks!

> My guess is that you would like this one to go with the other two rather
> than via the RCU path.

Yes ;) I hope none of the RCU experts will object.

Oleg.

