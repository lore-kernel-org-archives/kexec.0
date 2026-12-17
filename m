Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A7606A32F
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41GNLdFf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5K9Gq6I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VQyhAsLjuuIUFjYkzUSph1LNFBrrvp8SVNt+FXO2Ww4=; b=41GNLdFfeuUe1dcMJJFjlqbBTP
	2GkR4CQaZAdV4Hg/J39sq8jES0FHG75n5Vnb3MQsGZo2PfJJXt2U2QvOlLNpda2pPgk7erOb4CtPJ
	PRV3uRFuiI7OiaslkGFNaWwoI06qftEy0Tbvb10f2OF3JJNxcABkzetbUli1aDmqYPZxmIWqfZEqP
	GSKSXIV/9xypWdqibKjeXnVZUt++oSMcnuzdIRFHF/WpC5D777B5uMVQrmlqHAHER0y/8XrE6I/9O
	eTu8mCHzi7NxXXY9bmmMiY9k1/kAu594vrmVzsNu6Jt/wctTNvnxWZvGRKyhQZGAKZ+5Eryz0LOjn
	IQxMljPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXJ-0000000GsGo-0KzP;
	Thu, 17 Dec 2026 13:28:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXH-0000000GsGP-3yyP
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:28:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 09A9D61404;
	Thu, 17 Dec 2026 13:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FBB91F00936;
	Thu, 17 Dec 2026 13:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514122;
	bh=VQyhAsLjuuIUFjYkzUSph1LNFBrrvp8SVNt+FXO2Ww4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P5K9Gq6IDxReBv9hFlxkeS9zB/An/vEb90NFx30HrDCYbAUKOorgKnC0f+FvuT2ZG
	 qW8eb5mBY9vt0lSTggHtMjk2et3ImZWyOmCttTCm0UI/Q/3cvnHejIKOA7LrKvq7Uw
	 HEe1uQrWcshlGbvvCAsDruYT/RTSbRicb3gp7xC0WeusE3cCdbiTazIMexcbKJU0+x
	 /NuaUP0+ARQL31KQ9/hCcPGA1UngKkSOA38Cy7e8vAa0OSTnAaF0ZgJ8j26h70ymFw
	 Yx35VX4baUhJa90yuFOYQfD3XXH+K1dCvuKxBwcVcdukZ8L/4N0p6f6xur67gkMCs8
	 uN8bsP2yERb0g==
Date: Thu, 17 Dec 2026 15:28:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	linux-kselftest@vger.kernel.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH 0/2] liveupdate: Check the ioctl number before reading
 the user size
Message-ID: <ayPjg7YJobb-USVy@kernel.org>
References: <cover.1796710977.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:23:26PM -0800, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() read the size field from the
> argument before they check that the command is one of theirs. So
> another driver's command whose number falls inside their ioctl table
> fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
> TCGETS on /dev/liveupdate.
> 
> Patch 1 checks the command before calling get_user(), as fwctl already
> does. Patch 2 extends the unknown_ioctl_number selftest with these
> cases.
> 
> Chris Down (2):
>   liveupdate: Check the ioctl number before reading the user size
>   selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
>     argument

I queued these for the next cycle, after the merge window they'll appear in
liveupdate-7.6
 
>  kernel/liveupdate/luo_core.c                    |  7 ++++---
>  kernel/liveupdate/luo_session.c                 |  7 ++++---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  3 files changed, 24 insertions(+), 7 deletions(-)
> 
> 
> base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

