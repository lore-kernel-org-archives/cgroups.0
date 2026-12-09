Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846864;
	b=RJZwyNcZ2m25gl9ilbuX6DHDUs5BzarqdiiKqptSFkKL7HTSbna06kqgw5IPqr3YLegi
	 7JYc4t+41M90bjFSLPam46TozkvhisQNoUvqyYqSX9/a0YxlqwjYoL+A9HaqqJ+BoWIBr
	 HhkQ3gQqkrWn8AEgWAz0jpNuHpJCm5OsOAhzxiED7rwHHV75MFnqly8+T4c9sjTTfk8AK
	 chD6rXMC3qJCpGIJrnuIYvZ4CNENEcZXmOQVwMom/4Z7o0KtmqSgvjXosYvO19N0BDxX7
	 y4EC9uhPRpzZz1ie+JtVtdUy34wriPzB/PdVSJG5LvDp++Y72ldPp8Hd85y6GSMH4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846864;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=N/PFPvKY+McvdZcIL5KP1ghDTx24BpyXBpOtSm0zJcE=;
	b=eBZw+F+HR8K+MUJ+bcg3aEVpUuVKSafhLY5ZrK14iH46zr7CXJO1tgsQZeKkNK7a59Q1
	 7GwHLJ0ay5bwed4c+8EHD05fvGOyWos7WuBaun7Jw0mAYT4gmTdVkGcgdRjp5zQJKwPDb
	 ctyvEC4oHQaihFvgid1iYzwmvjfJsJ9GuY2/CxSMbBA3sNOALCN/jITof5Xp+rRcod36W
	 KWVFkTSyqNUMq49Jire9DcVjtrvzg918GuiI+v90J6lboS/YymHK4X/Uj2OK3raqQByty
	 xGsBDu8VauFmaLXNJbJXlPGZeLC6SzWu30gj3R5jM8ntkVKysDWbwI5eBBLHXRC2tsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYyBHLTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC59C606A31A;
	Wed,  9 Dec 2026 20:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYyBHLTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C20E1F00936;
	Wed,  9 Dec 2026 20:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846863;
	bh=N/PFPvKY+McvdZcIL5KP1ghDTx24BpyXBpOtSm0zJcE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=XYyBHLTGAtLmdji3eImjZTzTfNrBy7qliwwHlfLVcLXRoOth/g3dnkuhnhmtN9Dsf
	 CjtCDgPvk5yt9MP4R+PqXgVHI84QnFJ40RF28vTodedK1ZdKuzQUjO/5KvQ5LNkyHZ
	 oEvli4+2q6FwVaKuyJavglbZkvFJIexXK0fy/s/RTIER7eG9bcQTkAsrorhSThskvs
	 Z5kv4sWkdASTnpV/xAIii6sHV18L8ai+r5Duprl70pnsxCNz2DG9/APG1OmA3TfEiJ
	 ZbwUPhPAVKri2X3DZQuQ9eIloFSzxMQoGEHlG9Y1q4Vjo8V4LWVimm6h/LIF5HyIwn
	 Ad5XRk1lO3iSA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3E218CE054B; Wed,  9 Dec 2026 12:07:43 -0800 (PST)
Date: Wed, 9 Dec 2026 12:07:43 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <5dbc83f4-f20f-4d41-96d4-6a07f0cfabef@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axlw_LXTGRZynZLK@redhat.com>
 <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
 <axmihekpNhK4km9t@redhat.com>
 <700a3e12-9d5b-4bba-9ef1-db84c5d49cf5@paulmck-laptop>
 <axmuzKDjpITTIXh8@redhat.com>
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
In-Reply-To: <axmuzKDjpITTIXh8@redhat.com>

On Wed, Dec 09, 2026 at 08:41:00PM +0100, Oleg Nesterov wrote:
> On 12/09, Paul E. McKenney wrote:
> >
> > > > My guess is that you would like this one to go with the other two rather
> > > > than via the RCU path.
> > >
> > > Yes ;) I hope none of the RCU experts will object.
> >
> > No objection here.  Maybe that is my Christmas present to you?  ;-)
> 
> Well... I suppose I can accept that... but only if you add "this is
> the most beautiful patch I've ever seen" to your Reviewed-by.

;-) ;-) ;-)

							Thanx, Paul
