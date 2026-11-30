Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0970606A31C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 17:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDeI+tlW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/gI5SgB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=krC135f6SiXqzX15NuI/A+FtjQc5ynCeDjs71b9lYio=; b=FDeI+tlWoqf0OYacdrJqEI/5Ui
	8eUJinvqHAu74PCWBl7aTVNAa3lo85MPe+jwt6u6SZPBoJxuPTDkXjc8Z47gOvYEjIr3dTCV9mHc0
	xhbXFpRGR8he9ImWH1/Q1bcCbYGSHHFbVvVes7D3crDnJNEEdpcngfFnT73aXQlXE2xoUaJXFtO7n
	UJ+VtZC15+piUS/LVHNqaSSW1GvSNBnROgvzVkZoqOARjlRlpA+rDHgHSxgmcN3h+OCdTxKh53XUz
	IyYrBeeoW+1EW8++vMbTy9RHnA7Pv6ejD/BrQrVp09i4aVHQh9BAShTX2GU4RuBw6/vmvvqrkIQgN
	X3aylHvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5UO-00000005WOm-281k;
	Mon, 30 Nov 2026 17:48:32 +0000
Received: from mgamail.intel.com ([198.175.65.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5UJ-00000005WNm-1C0K
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 17:48:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796060907; x=1827596907;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=krC135f6SiXqzX15NuI/A+FtjQc5ynCeDjs71b9lYio=;
  b=N/gI5SgBxFNP1kwdeASqql92IQgJ3jzgvS2k5/rJVukKLx1xJK7TRGH9
   8BubiCcNURccQzT7/WjqOh3iwnwGpUZuqbnB6a8wo/3NHNN8oDYnhLzcp
   NyI72mzp0pcb214y/QdFwtsDUgdzoh+8HeiuepXUVKK347lybhyEYwMHS
   lxGjxtpvJRfxu9Go3WChjLuSZVqi14jO03cZ9CVPJdosF73wJN+yWrBfa
   CM/fbIT2rp1P1ZowuuJoHNjiJhpNGLYko7S3KU8me0J/BFJ4RJVGGqVa8
   1oQBLrrkK10WG0l56Vm5mPhsPki7dzFFWIXTl/jO+oASAc9KZFR6ETQe1
   Q==;
X-CSE-ConnectionGUID: +jdyuOHjSKOVx+maQihx/w==
X-CSE-MsgGUID: HP85GEBcRAWIc7nDBhjVjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4810991"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4810991"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:48:25 -0800
X-CSE-ConnectionGUID: IKN0HB3MQsSpfscFPS8hRw==
X-CSE-MsgGUID: uy0SLWHFSVG1ZHrSc5Zb1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="15001092"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO jcompost-mobl.amr.corp.intel.com) ([10.125.110.223])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:48:24 -0800
From: Jeremy Compostella <jeremy.compostella@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>, ardb@kernel.org,
Cc: ilias.apalodimas@linaro.org,  linux-efi@vger.kernel.org,
  matthew.k.gumbel@intel.com,  kernel-dev@igalia.com,  kernel@gpiccoli.net,
  kexec mailing list <kexec@lists.infradead.org>
Subject: Re: [PATCH] efi: efibc: Optionally report panic as a reboot reason
In-Reply-To: <e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com> (Guilherme
	G. Piccoli's message of "Mon, 30 Nov 2026 11:18:10 -0300")
References: <20261108003549.745697-1-gpiccoli@igalia.com>
	<87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
	<e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com>
Date: Mon, 30 Nov 2026 10:48:23 -0700
Message-ID: <87h5gyrz14.fsf@jcompost-mobl.amr.corp.intel.com>
Organization: Intel Corporation - 2200 Mission College Blvd. Santa Clara,
	CA 95052. USA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_094827_353653_2331ADE3 
X-CRM114-Status: UNSURE (   9.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-=-=
Content-Type: text/plain
Content-Disposition: inline

"Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:

> On 12/11/2026 17:44, Jeremy Compostella wrote:
>> It looks good to me.
>> 
>> "Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:
>
> Thanks Jeremy! Do you agree if we add an Acked-by from you? Or maybe
> other tag if you prefer?
Acked-by works for me.

> Ard, WDYT about this one? Very minimal compared to the previous approach heh
> Is it OK from your perspective?
>
> Thanks,
>
>
> Guilherme

-- 
Jeremy
One Emacs to rule them all

--=-=-=--

