Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842855;
	b=oADJgyfzCOdYd7E/RAxH2B4R9YhjsqKRA+ceUGgDMgQKuFMBMIruvP+Anf3nKDBJ/ada
	 RvfaJLfNVN2vDpKekjlIW5MgolXhl6sjdtESYzMoCzz9dHP1XKSwMxTg7cQtoV+88Lxkm
	 LDH556/DyN4O0nBvCRs/Ss2HWbZnzmlGxlhVq2Sb5/dFQiPbBwsq09+QPMaOQSbbiKUqL
	 QpZaGw+cEG2e6DZ27JIf3LM3XeTs2hZ9XjDAOBl2j5EwlkRTPe9FNsua1rwjGJ6pqyUiF
	 hgpmrJyAQQTFxo6P9285AxSONj2DA1OqQrLR1M8/ZXsxMu0q9mmCpsbXa2CET6scrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842855;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=73DJElh6mpgAK7qQnThSsZEU7eekSRJujGsphQb5kmg=;
	b=jY5ux/kc3Dal1PxVwh0Nxa/AWo/TdmBXUDfjeOskAjpAPiyHVr+LVmuwpwzj5ox2zbqE
	 WYbctSekozUjjwis8+daN/Y+1EgipPdpnzPW1+CKgB/e4IW87x3F2Qz5mewmS8J4XlWus
	 tFmqY25KSrE7/0naWnhqHyyFpRc6Rl64nEEzevirFtD8tK0S3XIfynBpt3Gwj8dKYORFC
	 R6/J3OzxgVFHGae50B7byG5oLrm09Pb+4DYzVWigmZfjul8hqJ1VQGg63qnT9FkVuwwcX
	 nCrbKHzR1zjT58YNQhOFJ3BTtana59f4EqWOSAG920xo2Oo2g4ycyRUEp809DCbYehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLlIo5II;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF1606A32F;
	Wed,  9 Dec 2026 19:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLlIo5II
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827251F00A1E;
	Wed,  9 Dec 2026 19:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842854;
	bh=73DJElh6mpgAK7qQnThSsZEU7eekSRJujGsphQb5kmg=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=gLlIo5IIB2k4LwgabigFRX0Dd+/rIFOGvrKb/apzjBUcrfqpQesT1iVuuPZy0fm0a
	 7DLvE7wHPy7KXqoIRPSCIScoFJEOQLGUwmbLKPsFuKQVVaaSdZQ1CSnUz9JRGWqVOn
	 WcQ0Hh653XnvdvQZAC1ct9h5ZL6jpgYlvCd4k76x0M8h1TQIko/mKnTOxfdICSoMi/
	 wxULsNgtBKBA7KQqUbjEY4iOJcvZAjHAKEo9hTDVI7KylDBIL2ZiqE1IcbWY6F3mCw
	 AIcLrWsVLO5Jec+hiW8o7VXJbvXgvG3PwZ4dP62XmAZdEXNMqDKlK/TDpfvWqofGrm
	 zkF6+vWNXXcDw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 38C37CE054B; Wed,  9 Dec 2026 11:00:54 -0800 (PST)
Date: Wed, 9 Dec 2026 11:00:54 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <700a3e12-9d5b-4bba-9ef1-db84c5d49cf5@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axlw_LXTGRZynZLK@redhat.com>
 <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
 <axmihekpNhK4km9t@redhat.com>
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
In-Reply-To: <axmihekpNhK4km9t@redhat.com>

On Wed, Dec 09, 2026 at 07:48:37PM +0100, Oleg Nesterov wrote:
> On 12/09, Paul E. McKenney wrote:
> >
> > On Wed, Dec 09, 2026 at 04:17:16PM +0100, Oleg Nesterov wrote:
> > > Add list_next_entry_circular_rcu(), an RCU-safe version of
> > > list_next_entry_circular(). The next patch will add a user.
> > >
> > > Signed-off-by: Oleg Nesterov <oleg@redhat.com>
> >
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> 
> Thanks!
> 
> > My guess is that you would like this one to go with the other two rather
> > than via the RCU path.
> 
> Yes ;) I hope none of the RCU experts will object.

No objection here.  Maybe that is my Christmas present to you?  ;-)

							Thanx, Paul
