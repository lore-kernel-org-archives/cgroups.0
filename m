Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494643;
	b=LnBgsc2zGHt6mBLXlQFZHSLNU8//dAk78DlIjePDhSVk3Fx9KBMsMDd1RhpJkvrF+pR6
	 zaScNeToktX7vfAO60ohGi7R6wWli3TPgsHPyH8y8r9cdoL7pj4394XQud2btUpuX3t6M
	 tiuSBNmaEtA6Kci/5mNM9VptQ7dyhs2rIhJlgD6rH+5o5Gy/TfmhCvnp2eee7TYXFHSmS
	 RqSGWgUJ+8WXtY8nCan9K1cmTLj3H+eMtefMnRjJPK9AB/KuhYdA1fCyFHq5/m2mkrmT+
	 DkRrowcfDrTvnZMp1AAvcYqnO+h7eSYt7g7OGh0pQlHNQ+dMFm+GRikb4a7QXXu8PQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494643;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=b46Nu2LpA+i4SN0yvmDZrPnLQRKkeD6BfmAr3UkHCF4=;
	b=DPdEw2sY9cp+BfGBYZqIdJd5vbKOuOCFyyGmEAITAoS7oWzSr/SJUk7n1CgYbObIPLe7
	 tl+O9MVLZnBmU3W5VDh5hQf1nje2aOTuEjagoNz/EXB5HMtTH82548TrmeYP7/yv9OQBK
	 tPQiendtuA7t9f23Hou2gi8D+Z8p9veEC6RoCArlXhDbs8M/FWzhVnymZN/SMg3E/34mJ
	 N8lVTDqFJOMdiH0q41/0DEyilNdcnLVbnho8b1MeNUZuwTRguwj67E+80HgiT4r7Wt8b4
	 TftRuHdYzrAMB2Z06SwiICHvAeQhGEoOyEXfV6EEjHwHauUthbm5sc5CXGLmUFEWuMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="W/khLTgk";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F15606A322
	for <cgroups@vger.kernel.org>; Sat,  5 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W/khLTgk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796494641;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b46Nu2LpA+i4SN0yvmDZrPnLQRKkeD6BfmAr3UkHCF4=;
	b=W/khLTgkLNud3oyZX3vsJrUXUSjHOTh2n6Ld1v2SULvO8z4+b5Sh1S2/nFue3PAI1gt8+w
	dn1ZpVlf3fqxjjrPV+YNo8oq5feiAz2miFi8rwBi0naGiif7twQHlzHBt4PRvPoBWt/T5g
	isn3omKV21SPskPP8c6syqrLH/TlCCc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-eJr1IYbSM8W53RaiaHyHsA-1; Sat,
 5 Dec 2026 18:17:17 +0000
X-MC-Unique: eJr1IYbSM8W53RaiaHyHsA-1
X-Mimecast-MFC-AGG-ID: eJr1IYbSM8W53RaiaHyHsA_1796494633
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1D8D6180055B;
	Sat,  5 Dec 2026 18:17:11 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 271DDC1A;
	Sat,  5 Dec 2026 18:17:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 19:17:10 +0100 (CET)
Date: Sat, 5 Dec 2026 19:17:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>, brauner@kernel.org,
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	Felix Kuehling <felix.kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axRVHMxacbVWuY86@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
 <1796489438.1.353697.0@kernel.org>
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
In-Reply-To: <1796489438.1.353697.0@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/05, Chris Mason wrote:
>
> On Sat, Dec 5, 2026, at 10:59 AM, Oleg Nesterov wrote:
> > TODO: we actually need an list_next_entry_circular_rcu() which we
> > don't have yet.
>
> It looks like we don't need it if check_unsafe_exec() uses for_each_thread(),
> like in patch 2 of my series.  With your change, everything else that calls
> next_thread() holds siglock or tasklist_lock.

Yes (although I need to recheck just in case).

But OTOH, if we add a simpler _rcu variant we don't need to change
check_unsafe_exec() ;)

And in general this makes more sense to me, this way
for_other_threads/next_thread/while_each_thread can have other
rcu-protected users.

Oleg.

