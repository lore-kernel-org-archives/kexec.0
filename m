Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E04606A31F
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 11:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O2YH+dx0;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=lsGta6AK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IZKRufYu4OFNDMXq5KWuNhaaeTrcNtt+rSQdQX+TJ+s=; b=O2YH+dx0zYYMIKsmmxJu+hvEjr
	lDi83ev8iHgogxPJkR1W7axNbpXqMqI4j6MbGp89busF51F6452r7byKfxtfKm/BygTB1kI6raUZ6
	pbV11VRxTiQzMeJ8iRrDMHFFa5pdZqKFXvGoBHSD1YzBHcRZdljlKpgxs1SMyStZldY+1axIjS9/+
	5m5EPPD+3FFEjh2QgfB9ZoDDZbiknw8gjxJ56+Kb1qCxmKj4eeEpc813PWy/Rai2yB1LvM/9gXdLX
	lCAeRT7Et0Teq3mnnqNQFhsgYVnoopblSodNmiceSl9DPhfxPoSwDHVZjOMbFUwqMnanGbsMaU/PW
	wLl7jHiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiV7p-00000003olQ-31qY;
	Tue, 29 Dec 2026 11:12:17 +0000
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.1.125])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiV7m-00000003ol2-20Jo;
	Tue, 29 Dec 2026 11:12:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798542734; x=1830078734;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IZKRufYu4OFNDMXq5KWuNhaaeTrcNtt+rSQdQX+TJ+s=;
  b=lsGta6AKxKpE54CZIf3yQQKw3Tg3ioSY6AHoTdwpidysNKSho3UwgYPm
   YRMevETiO0RtBNpfkvJmBg9Jrqgp3Oo5FxNlieGQP6TbIBkFtA+PLxcC7
   mvlXJJghtxZd6wQpdvHTh6V67FXO6pVfWY+PUn0XUY1LgpPwIWMyy9K+h
   +DzglGnc8XJWfq2sAo+e+VcTJlOV/8XpqzNylFRdR5bykbka/qFHJ+Hso
   VNjJNggDyHJO74OI137O/NMbdKVFiKlQXXaqMalFZkZlac7/SjtsEYqwa
   KLWJW287drcx97aA6wa/ZWkuW9HrNRdogXQu/NfKEjzrGF5/zFznnYOnG
   A==;
X-CSE-ConnectionGUID: H1LadofbT8Ctk1dw+x0YBg==
X-CSE-MsgGUID: sxsLvqPdS9OU7wkAhTWnUw==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38351634"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:12:08 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:18577]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 073cdb7c-5b31-44df-8aaa-3613ab1e7d42; Tue, 29 Dec 2026 11:12:08 +0000 (UTC)
X-Farcaster-Flow-ID: 073cdb7c-5b31-44df-8aaa-3613ab1e7d42
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:12:08 +0000
Received: from dev-dsk-fparola-1b-85ea2014.eu-west-1.amazon.com
 (10.13.236.104) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:12:05 +0000
From: Federico Parola <fparola@amazon.de>
To: <rppt@kernel.org>
CC: <akpm@linux-foundation.org>, <alex@ghiti.fr>, <aou@eecs.berkeley.edu>,
	<baoquan.he@linux.dev>, <bradley.morgan@linux.dev>, <fparola@amazon.de>,
	<kexec@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
	<nh-open-source@amazon.com>, <palmer@dabbelt.com>,
	<pasha.tatashin@soleen.com>, <pjw@kernel.org>, <pratyush@kernel.org>,
	<stable@vger.kernel.org>, <thunder.leizhen@huawei.com>
Subject: Re: [PATCH] crash: Fix crash memory reserve dead loop when low and high limits match
Date: Tue, 29 Dec 2026 11:11:53 +0000
Message-ID: <20261229111153.56105-1-fparola@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awMYl7QyfPtbM-PC@kernel.org>
References: <awMYl7QyfPtbM-PC@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_031214_604618_8D00743B 
X-CRM114-Status: GOOD (  21.24  )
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, apologies for the late reply,

On Sun, 22 Nov 2026 18:30:15 +0200 Mike Rapoport <rppt@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 04:07:41PM +0000, Bradley Morgan wrote:
> > On 19 November 2026 09:37:27 GMT, Federico Parola <fparola@amazon.de>
> > wrote:
> > >On arm64 with neither CONFIG_ZONE_DMA nor CONFIG_ZONE_DMA32,
> > >arm64_dma_phys_limit is PHYS_MASK + 1, so CRASH_ADDR_LOW_MAX equals
> > >CRASH_ADDR_HIGH_MAX. If the first crashkernel=size[KMG] attempt fails,
> > >reserve_crashkernel_generic() falls back to [CRASH_ADDR_LOW_MAX,
> > >CRASH_ADDR_HIGH_MAX), which is empty. That attempt fails too, and since
> > >search_end still equals CRASH_ADDR_LOW_MAX the fallback is taken again,
> > >forever. Boot stalls after the "Initmem setup" messages.
>
> This is really hard to read :/

I agree, here's an alternative version that should be easier to read. If
you like it I'll use it in rev 2:

  When booting with crashkernel=size[KMG], the kernel first tries to
  reserve the memory below CRASH_ADDR_LOW_MAX. If that fails, it retries
  between CRASH_ADDR_LOW_MAX and CRASH_ADDR_HIGH_MAX.

  On arm64 without CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, both limits
  have the same value, so the retry searches an empty range and fails.
  The code detects a failed low memory attempt by checking
  search_end == CRASH_ADDR_LOW_MAX. This is still true after the retry,
  so it falls back to high memory again. The kernel retries forever and
  boot hangs.

  I hit this on a kexec handover (KHO) boot, where early allocations are
  limited to the KHO scratch areas and the first attempt can fail.

  Only retry in high memory when CRASH_ADDR_HIGH_MAX is above
  CRASH_ADDR_LOW_MAX. Otherwise print "cannot allocate crashkernel" and
  continue booting without a crash kernel reservation.

> > >The first attempt can fail on a kexec handover (KHO) boot, where early
> > >allocations are confined to the KHO scratch areas.
> > >
> > >Commit edb907a61333 ("crash: fix riscv64 crash memory reserve dead
> > >loop") fixed the same loop for crashkernel=size[KMG],high. Skip the
>
> How is this related?

It fixed the same endless retry in the opposite direction:
crashkernel=size,high falling back from high to low memory when
CRASH_ADDR_LOW_MAX == CRASH_ADDR_HIGH_MAX. The low to high fallback was
left as is. I'll drop it from the message if it doesn't help
understanding the fix.

> > >fallback to high memory when there is none, so the reservation fails
> > >with "cannot allocate crashkernel" and boot continues.
> > >
> > >Fixes: 0ab97169aa05 ("crash_core: add generic function to do reservation")
> > >CC: stable@vger.kernel.org
>
> Do you see this in field or it's what some sort of analysis shows?

Yes, I hit this hang booting an arm64 kernel without the two config
options above, using KHO with limited scratch memory.

Thanks,
Federico

