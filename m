Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845274;
	b=Virhol9JErnIFOyaH8xHbQZbEy5e9y3Ky5+9RT+ajOukDZEO6H+SR6EeMhTxp/TuQEVM
	 lnM09LJMBpL5/rwzZGucj+xkrYG+g/V1Zm73T6EUihTP+KcMqpqlUh4cQY05tYxOZWwoK
	 7bHXqL1g1VQVT2oM41vc3RP92Phl4/bcigRiUFN1nEr4TF21VYp3qdCCD/LJx8/VIVPVj
	 XbExlUFmRe+wbz2PyYfZXZbzcmxHIBNyIwPn0kIAbzJmfrbhcRkGgzOqJrUq4jS4mcZ8R
	 y+AQLmnxbXaCLQJb4dDvVe/uaky8gS+ewSaezIKBQgMXBuo80FAH6ol6I1xpsGefFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=JKdnsVSfjcusPLQ5SVn1m7e/uT3o1sFZgRMEFFbRm3A=;
	b=jacu5xVuLFi6qtP6SOkT5vK9fd1/NQvKDq1bbhfD2GRoQ59xBjxi+DY34fjYpV7f+7wT
	 RMGbWscPc3kpUS3iBaIkI/N9r5tfuwa6D4WKgwulXjIB6Ul9iWQAHkJ7WmjhsdGsSumIG
	 JmwqhmZuWXYkaOFPzKqQZSgWefBxwTxvfROD/Nhu75UioNhtgqV7e9dywDkpKLUulhROQ
	 BA5p21lq2gRV1uFH769aknNetbILLaXjPTA/Rbnmo6zzMXEK58Zx+BR6adWn9Ffkf5iyf
	 UEs5Oble+w/Rr31zY2uipZXfNURKo5NGA3C45scftCsHGA1nRYtvwI9z/dOkq68ui2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aslh9EL9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41EF606A31A
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 19:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aslh9EL9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796845273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JKdnsVSfjcusPLQ5SVn1m7e/uT3o1sFZgRMEFFbRm3A=;
	b=Aslh9EL9X6DPqEEP53N+38ptyteYavORjqDOqAwhwz7/VnzbF5DNvBlOdlJWAAu3AV5Cha
	GYU/OKD1GVOIWFxyVyMG0cQsk2PkC9qxA1Clnq5VE5mf5oIAvabNPdBKFhWVSjwC0bQlKR
	JkEs0fVFlwIW0kQUxftUGW+2ZZirsu0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-g5ntf5gFNtWTKX0iiaJWYw-1; Wed,
 9 Dec 2026 19:41:06 +0000
X-MC-Unique: g5ntf5gFNtWTKX0iiaJWYw-1
X-Mimecast-MFC-AGG-ID: g5ntf5gFNtWTKX0iiaJWYw_1796845264
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CADCB191BF30;
	Wed,  9 Dec 2026 19:41:03 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id AAD783000D9E;
	Wed,  9 Dec 2026 19:41:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 20:41:03 +0100 (CET)
Date: Wed, 9 Dec 2026 20:41:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <axmuzKDjpITTIXh8@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
 <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
 <axmihekpNhK4km9t@redhat.com>
 <700a3e12-9d5b-4bba-9ef1-db84c5d49cf5@paulmck-laptop>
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
In-Reply-To: <700a3e12-9d5b-4bba-9ef1-db84c5d49cf5@paulmck-laptop>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/09, Paul E. McKenney wrote:
>
> > > My guess is that you would like this one to go with the other two rather
> > > than via the RCU path.
> >
> > Yes ;) I hope none of the RCU experts will object.
>
> No objection here.  Maybe that is my Christmas present to you?  ;-)

Well... I suppose I can accept that... but only if you add "this is
the most beautiful patch I've ever seen" to your Reviewed-by.

Oleg.

