Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672E6606A31F
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 01:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kXDj2ndU;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cCCwgzXZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ICd27oemImcwTOrYf9MLKnIjhRyPvShf7PZP0PBZ+T4=; b=kXDj2ndUC9L41bnCBhWqv0q2uB
	NbcbLNmLYkSIXsm5FkU1YrhqY8l+1RClCKMKK3REWQfzitqNHlTdWyQCe6Tz1UadM1p7cHGUUv0OU
	+31WhnnE+lfTUJ+D/p17zwFGYc6C+zPtc4O5XAq6l839MRHR4H94nsAx0OUSMxg4fhOMNmchjEPej
	bmJoO/o5QVwwaV8CnOAoq3pMiBUU+8AcoiEUSL6dYheCnG0SHH/KBB4gbIyI8DdvncjOKWlp21IPT
	wbSYWI++Gjeuk1Rhwhwrrug1LL+L1GuGUmtWUHi2SI6fwB/2lRmhHAuAVfprhpwDD4YhYb3I6R8Ng
	nWbitQFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiibt-00000004ssL-24ez;
	Wed, 30 Dec 2026 01:36:13 +0000
Received: from out-176.mta1.migadu.com ([2001:41d0:203:375::b0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiibo-00000004srA-1dT9
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 01:36:12 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=DXjzLkBVpQDAlu92OYqWwd3uRa+EYgEdi0BSz+ICUkc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798594561; v=1; x=1799199361;
 b=cCCwgzXZpeCBro3x1c2yVVW4EGRHH7BGFcIVTUsDQ9oWyEEW5GS+ct2bx5c2iqcz5VhRrlK/
 MmbSxZ9UNpmahDaYmX6g/lAbMQWT+JSmdDDSbxJoMlrZ4hb+sOX3Z2BPJtBVKBZio4CDj9UD6N0
 vpcpRoAZjYEeHheQlDe0S4Gw=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 6e247155b8d527df;
	Wed, 30 Dec 2026 01:36:01 +0000
X-Mizu-Trace-ID: 6e247155b8d527df
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 09:35:50 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Federico Parola <fparola@amazon.de>
Cc: rppt@kernel.org, akpm@linux-foundation.org, alex@ghiti.fr,
	aou@eecs.berkeley.edu, bradley.morgan@linux.dev,
	kexec@lists.infradead.org, linux-riscv@lists.infradead.org,
	nh-open-source@amazon.com, palmer@dabbelt.com,
	pasha.tatashin@soleen.com, pjw@kernel.org, pratyush@kernel.org,
	stable@vger.kernel.org, thunder.leizhen@huawei.com
Subject: Re: [PATCH] crash: Fix crash memory reserve dead loop when low and
 high limits match
Message-ID: <azRf9lx50qNroJDo@fedora>
References: <awMYl7QyfPtbM-PC@kernel.org>
 <20261229111153.56105-1-fparola@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229111153.56105-1-fparola@amazon.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_173609_381372_E9F783C0 
X-CRM114-Status: GOOD (  29.49  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 at 11:11am, Federico Parola wrote:
> Hello, apologies for the late reply,
> 
> On Sun, 22 Nov 2026 18:30:15 +0200 Mike Rapoport <rppt@kernel.org> wrote:
> > On Thu, Nov 19, 2026 at 04:07:41PM +0000, Bradley Morgan wrote:
> > > On 19 November 2026 09:37:27 GMT, Federico Parola <fparola@amazon.de>
> > > wrote:
> > > >On arm64 with neither CONFIG_ZONE_DMA nor CONFIG_ZONE_DMA32,
> > > >arm64_dma_phys_limit is PHYS_MASK + 1, so CRASH_ADDR_LOW_MAX equals
> > > >CRASH_ADDR_HIGH_MAX. If the first crashkernel=size[KMG] attempt fails,
> > > >reserve_crashkernel_generic() falls back to [CRASH_ADDR_LOW_MAX,
> > > >CRASH_ADDR_HIGH_MAX), which is empty. That attempt fails too, and since
> > > >search_end still equals CRASH_ADDR_LOW_MAX the fallback is taken again,
> > > >forever. Boot stalls after the "Initmem setup" messages.
> >
> > This is really hard to read :/
> 
> I agree, here's an alternative version that should be easier to read. If
> you like it I'll use it in rev 2:
> 
>   When booting with crashkernel=size[KMG], the kernel first tries to
>   reserve the memory below CRASH_ADDR_LOW_MAX. If that fails, it retries
>   between CRASH_ADDR_LOW_MAX and CRASH_ADDR_HIGH_MAX.
> 
>   On arm64 without CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, both limits
>   have the same value, so the retry searches an empty range and fails.
>   The code detects a failed low memory attempt by checking
>   search_end == CRASH_ADDR_LOW_MAX. This is still true after the retry,
>   so it falls back to high memory again. The kernel retries forever and
>   boot hangs.
> 
>   I hit this on a kexec handover (KHO) boot, where early allocations are
>   limited to the KHO scratch areas and the first attempt can fail.

So, on arm64 w/o CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32, there's only one
searching area and there should be one attempt to search and allocate.
If it failed, just failed and print the failure message, no need to try
2nd again. If you limit the system RAM to a smaller value, and try to
reserve a big crashkernel region, say setting mem=512M in kernel
cmdline, then crashkernel=512M, you should see the same error happening.

Then it's a bug of corner case, and worth a fix. Usually we describe the
problem encountered firstly, then why it happened, then how it's fixed:
1, what
2, why
3, how
This is how I usually organize the patch log. Hope it helps.

Thanks
Baoquan

> 
>   Only retry in high memory when CRASH_ADDR_HIGH_MAX is above
>   CRASH_ADDR_LOW_MAX. Otherwise print "cannot allocate crashkernel" and
>   continue booting without a crash kernel reservation.
> 
> > > >The first attempt can fail on a kexec handover (KHO) boot, where early
> > > >allocations are confined to the KHO scratch areas.
> > > >
> > > >Commit edb907a61333 ("crash: fix riscv64 crash memory reserve dead
> > > >loop") fixed the same loop for crashkernel=size[KMG],high. Skip the
> >
> > How is this related?
> 
> It fixed the same endless retry in the opposite direction:
> crashkernel=size,high falling back from high to low memory when
> CRASH_ADDR_LOW_MAX == CRASH_ADDR_HIGH_MAX. The low to high fallback was
> left as is. I'll drop it from the message if it doesn't help
> understanding the fix.
> 
> > > >fallback to high memory when there is none, so the reservation fails
> > > >with "cannot allocate crashkernel" and boot continues.
> > > >
> > > >Fixes: 0ab97169aa05 ("crash_core: add generic function to do reservation")
> > > >CC: stable@vger.kernel.org
> >
> > Do you see this in field or it's what some sort of analysis shows?
> 
> Yes, I hit this hang booting an arm64 kernel without the two config
> options above, using KHO with limited scratch memory.
> 
> Thanks,
> Federico

