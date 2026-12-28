Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15A5606A31F
	for <kexec@archiver.kernel.org>; Mon, 28 Dec 2026 15:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rP81E164;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=sAIHbmId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3cAcuIXj23yscoMOz8KLW4bVmQdwtVBGbZJ5Bp009M=; b=rP81E164+p/9XqhPmHafcQESpW
	VhdpLM4GmjU/DwpSTVsVgRCnxIc8pI8KqW4WB9yo93Z7+Gp5WuFrlYoWffcf4wN+T+vE8R9uNrvtf
	+pXCyjaLrDgYxkusJ3G2cQBJ+4n5B3TNIuVERtjIsHhJwBptfFrorSd2UV+xTSGHizLw09aodDoAU
	k/gV9f4RLCeN0XBNlq0hfryEELzPOo1xwBixqiJoIE1dxGp9UUiCoesN4kugpvWaCHm191DeFyqXV
	2CphUiRBee2BPS3OBJZJn1oxwZyA+YmmIiFa2TBBCBPiYcsahDAIYSNkAbuDy05ls9zXutchixWlk
	Cp7jnXFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiClI-00000002WTK-2Nd3;
	Mon, 28 Dec 2026 15:35:48 +0000
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.155.198.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiClC-00000002WSt-3aw1;
	Mon, 28 Dec 2026 15:35:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798472142; x=1830008142;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=j3cAcuIXj23yscoMOz8KLW4bVmQdwtVBGbZJ5Bp009M=;
  b=sAIHbmIdgsdnzO0mtNFugRIMAQZ+mZFmGbL5E7DgfT/ex5XuPrFGqoED
   fKx6FlExpzPQAUL44jHP5HwabfIq3f5Mkz9IYsrk3qR8Ys8RnTyjnobTT
   vrGWajZ3ixrl30QfR4YEpSVgq7TwRvLuHcAvmpoQi7UNAFxmkblH/dcBv
   vgWy33FNcim/pk/lKblZf47Pfm5BGY1yMG7jcY55sP4dOnt7Vu0BZdQCC
   0xB3DOq6EuvGUtyaSXS04RNlCQOlyFG8hBFUngskGTlfNKCFfRgEmLJB2
   tf081Dimpxbp5f/UfPoov2cloDd1B7OMxVKZ8vFM8fNHzVNJnnYtvO6w7
   g==;
X-CSE-ConnectionGUID: aWhReh18SE+LzfsRjdodeg==
X-CSE-MsgGUID: zrQRlqyQRt+aI2SqazPBbA==
X-IronPort-AV: E=Sophos;i="6.29,132,1794873600"; 
   d="scan'208";a="38213015"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 15:35:31 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:24179]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id b10f0e28-bee4-4866-8523-babd4702f4bd; Mon, 28 Dec 2026 15:35:31 +0000 (UTC)
X-Farcaster-Flow-ID: b10f0e28-bee4-4866-8523-babd4702f4bd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 15:35:30 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Mon, 28 Dec 2026
 15:35:28 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Chris Down <chris@chrisdown.name>
CC: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, "David
 Woodhouse" <dwmw@amazon.co.uk>, Evangelos Petrongonas <epetron@amazon.de>,
	<nh-open-source@amazon.com>, <liveupdate@lists.linux.dev>,
	<kexec@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec for parked CPUs
Date: Mon, 28 Dec 2026 15:35:16 +0000
Message-ID: <20261228153516.79775-1-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
References: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_073542_978420_37DF0643 
X-CRM114-Status: GOOD (  18.42  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thank you very much for having a look.

On Fri, Dec 25, 2026 at 07:18:07PM +0000, Chris Down wrote:
> I think the general approach is right. But I do have concerns about that
> every CPU parked without a workload is now taken back at boot.
>
> Also this oopses at boot with BTI:
>
>     Internal error: Oops - BTI: 0000000036000002 [#1]  SMP
>     pc : cpu_preserve_early_init+0x0/0x124

The cpu_preserve files are built with -mbranch-protection=none to
prevent PAC key mismatch aborts, which also disables the BTI landing
pads. Could you please give it another try with either
-mbranch-protection=bti or CONFIG_ARM64_BTI_KERNEL disabled?

> Damian Dinoiu writes:
> >This RFC presents cooperative kexec as a release mechanism, but it can
> >also be packaged as a workload. The incoming kernel would then look for
> >the CPUs that run the cooperative workload and release only those at
> >boot. Cooperative kexec can also release the CPUs of other workloads,
>
> I'd do that. With this design the next kernel can't tell a CPU that is
> waiting for it from one that was parked for something other reason, and
> userspace cannot signal anything either :-) That seems bad.

The next kernel does tell them apart by the capabilities in the mailbox:
it releases only a CPU that waits in its park loop with CAP_COOP.
Indeed, right now there is no mechanism that userspace can use to either
set the capabilities or choose between different workloads. We should
definitely add those in future iterations so that userspace will have
full control over the behaviour.

I would still prefer to keep cooperative kexec as a release mechanism.
It could be used in case a workload exits early, or even to release CPUs
after boot. But it can be easily moved to a workload if needed.

Thanks,
Damian Dinoiu

