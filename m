Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211D8606A32D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uc8F+vN5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apRrrPa4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=; b=uc8F+vN5FjmZKsbILo+ACwAvyb
	62FfmyHRAiO5gXRrTxCMjWTTNGugfGiVw6QBhBP+uUiZ1//S5ii7eHPBsny7m6y42MDyTksVA9AoZ
	xHO3LIv3oA0WlEZENQXQis43dnGW7VKFjSSq3lUIryWep26hg4Rwr6kP1oEmp1blE2N7fU7FQaFOG
	s3c1J65XBmRq3QLfNYLb2SDvALenzpl9gGpa/5Mdn/zUYhxp4HEwlmYplXJyLDR09kKXKt9CECL8x
	jIBa6Qq+lzncB10sA/TG/olfoQGrCqtGo8gQgjbGtDsbB6LrWZ1JfMApqVGVKWQ3NyUXbNz0cf4Cp
	uQU/s4hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1nC-00000006liz-2rjW;
	Mon, 14 Dec 2026 08:52:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1nB-00000006lin-1tg3
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:52:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2F3C4194F;
	Mon, 14 Dec 2026 08:52:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E331F01563;
	Mon, 14 Dec 2026 08:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238340;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=apRrrPa4KjZJOU5kBjIMw0eFk/QUKv9QKX3bkRl5OxnWr6u4WFNp1DygCM9cOpLeQ
	 zXuA/rRvftrdp2QVvfDU6cTCWVtvSl7PPuMVtx4SD3V3OQNNMA0YjOIP9T8rkZoscZ
	 NhSVCFbORpXy8GV9l2lf8jrIpBLbJQt6UHBiRVWxNRYhxCvzTL8IX959SEpZaC/r/1
	 0p0pDZwQjA66wWrLNbxFECQuaaFqR+VEyYY4bpyaRwUnHC7Ikagf5luHTrnI0MVC+B
	 oaiFex6HxtnL19AZjLJY3mebaN8q1pAU0omsoavW8RFbGxQfpayKIKDKzX0XKQcpWf
	 y6swzWI/yxomw==
Date: Mon, 14 Dec 2026 10:52:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "longwei (I)" <longwei27@huawei.com>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, shuah@kernel.org,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
Message-ID: <ax-uPmVcmqiNYUeP@kernel.org>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
 <179716038181.3624414.4279812146678345240.b4-review@b4>
 <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:37:35PM +0800, longwei (I) wrote:
> Hi Mike,
> 
> Thanks for the review. I agree with your points below and will address
> them if we keep the freeze-time re-sampling approach.
> 
> However, Pasha suggested a different direction: disallow altering a memfd
> (including F_ADD_SEALS) once it is preserved, which would make the
> freeze-time re-sampling unnecessary and remove this class of corner cases
> altogether. I've replied to him separately to clarify the exact scope and
> errno. If we go that way, this patch would be replaced, and the points
> below about the freeze path would no longer apply. I'll wait for your and
> Pasha's input before respinning.

I agree with the direction Pasha suggested, let's continue the discussion
on that subthread.

-- 
Sincerely yours,
Mike.

