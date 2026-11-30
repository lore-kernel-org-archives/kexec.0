Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B497C606A33A
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XbqebUBw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZekQbof
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=; b=XbqebUBwk1LW4mSiqAmOjiuorz
	KgjdMsRPsEW8fskPU0M54l0wUkDrBm44TCn7ZZ4aeqJHiGuqChKz8vdzINHsRrA3uICbc0oaE56rN
	fmg0biS4/Z8XstzzM3ZqlMTr9aBoIhHmxs9F9GeCrSBLCaN77Jh7R9O684zqVmRDj9j/TIausv1QT
	XI7A2Lq/MJaf2pENQ/fg9Lywm7DLjn0C96CGoAceBV3Pxt/Aa0eSFBXRLdK4ngajnSQNRDDu1zZjK
	agVZLqyshH5b/EPSY1b4yxDMA42pHVW8QAbXZWdao3FAoDxkIRMaiXKRJfiYGwIM+CHcRPWDSnUuU
	Uo+D9b5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n4-00000004yKB-0iBm;
	Mon, 30 Nov 2026 14:55:38 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2mz-00000004yII-1mQr
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 14:55:34 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c40aa03ded8so80742966b.2
        for <kexec@lists.infradead.org>; Mon, 30 Nov 2026 06:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050531; x=1796655331; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=GZekQbofKGWKTXj2RXJZZ/ODqJ52vTxN0mYFtPAf8extkQSUIfFM++5KB9iuJ2mZRC
         g+s6asF8AAfs+124AMmSpc7HusfHE9UirJiuHMIlkZoexYkgDNasVfaEuBZ9mZIPkCRY
         gHs68JG8JfQR32Ql+FDKav7JY/dJqik6M0kitPrcovPcOPnOszkf+8jBR4xalMu1mCBF
         WMeUBgSx/Cy/238/85/QgMDv5Er+J9Aja0MNMDD4JUCveyhLl6JtNi50ulk9l1fkdqFd
         MwzvMBPHgFQSzqOX5PZ7aYOTevjQNqzw8q+1SADq+viPyh/HB4KIxS6qrZZeENlYaqnL
         Vp3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050531; x=1796655331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=g79QTpZ29/WgjaVNIifewgzNxSifJW+HObbDZiA74gUTVF0yChaWIbm8/vnSJGdibr
         cFQPUhx5+ZoDcQ35gVv9QYmKr9j+ZvrPfK6JElosaobByMMXvZcWBO9Xz9qU4znA+1kp
         L2O2JnBgcxqG80lwmDAtEZhaBk9czi9CTbT61ZC4QAqFrR6hwjD6VenW70gQvaKaDiUl
         JCDnSHDdArj/YyWjSdpiKGUrP2k+O1bC3Vc0qzdQ4dl58I7S/XD6rjtCgKR/nU8WLVvE
         P/TIhSjncRXXoAg3ddWUOcp171II+6HrwsFLVbm8IN07Y2MBdGkK5fLaNOIQXGVxh9I7
         8/pQ==
X-Forwarded-Encrypted: i=1; AL+hErHcO3ojKOt8647/J2ZjOwL9LZYXTi3pgdhnftVbkZAcVbV5W+IXLgKuGq3cOU/T5EB8MiwmvA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9vUSzj8JFmzbKsm64x92n/356rCavmJVDia6PKwbAm249rBomS
	ZbfBYDpK30xs9RhyoqJ6zCkTMNIYr3M6mcO99os2wOCSmVG0J5on6aeM0sV3FRM4g87Q4yz4f9m
	vMg1i4VwX0a1dd6SSPA==
X-Received: from ejbca20.prod.google.com ([2002:a17:906:a3d4:b0:c33:12e4:e7d0])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:1b1a:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c513a99a675mr2654892966b.16.1796050530840;
 Mon, 30 Nov 2026 06:55:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:55:30 +0000
In-Reply-To: <avntYdLF2xvDh47A@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-3-tarunsahu@google.com>
 <DMRK0PU0VCN3.15F59WLOQ05P4@soleen.com> <avntYdLF2xvDh47A@kernel.org>
Message-ID: <9huzv75emkrh.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 02/19] kho: block: Record the entry size in the block header
From: tarunsahu@google.com
To: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065533_504099_F2DD9D04 
X-CRM114-Status: GOOD (  34.12  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Rapoport <rppt@kernel.org> writes:

> On Tue, Nov 10, 2026 at 08:10:32AM -0500, Pasha Tatashin wrote:
>> On Tue Nov 10, 2026 at 12:01 AM EST, Tarun Sahu wrote:
>> > Subsystems using the KHO Serialization Blocks framework currently do
>> > not record the serialized entry size in the block header. The entry size
>> > is only known to individual callers, which must track and store it in an
>> > owning serialized data structure. If a newer source kernel adds fields
>> > to an entry, the changed entry size breaks the stride when an older
>> > target kernel iterates over blocks.
>> >
>> > Add an entry_size field to struct kho_block_header_ser. On the outgoing
>> > side, record bs->entry_size into every block header during allocation.
>> > During restoration, derive the entry stride directly from the block
>> > header instead of relying on caller-supplied dimensions. The
>> > kho_block_set_init() interface remains unchanged. A zero entry size,
>> > or one that differs between blocks of a set, is rejected during
>> > restoration.
>> >
>> > This change modifies the serialized layout of struct kho_block_header_ser
>> > and shifts the offset of serialized entries within preserved blocks.
>> > Bump KHO_FDT_COMPATIBLE from kho-v4 to kho-v5 so that pre-v5 and post-v5
>> > kernels cleanly reject mismatched handover state during boot. Also
>> > update the stale compatible string example in the documentation.
>> >
>> > Suggested-by: Pratyush Yadav <pratyush@kernel.org>
>> > Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> > ---
>> >  include/linux/kho/abi/block.h          | 10 ++++----
>> >  include/linux/kho/abi/kexec_handover.h |  6 ++---
>> >  kernel/liveupdate/kho_block.c          | 32 +++++++++++++++++++++++---
>> >  3 files changed, 38 insertions(+), 10 deletions(-)
>> >
>> > diff --git a/include/linux/kho/abi/block.h b/include/linux/kho/abi/block.h
>> > index 36bdbaf9b3b8..a40b0906c821 100644
>> > --- a/include/linux/kho/abi/block.h
>> > +++ b/include/linux/kho/abi/block.h
>> > @@ -40,9 +40,10 @@
>> >  
>> >  /**
>> >   * struct kho_block_header_ser - Header for the serialized data block.
>> > - * @next:  Physical address of the next struct kho_block_header_ser.
>> > - * @count: The number of entries that immediately follow this header in the
>> > - *         memory block.
>> > + * @next:       Physical address of the next struct kho_block_header_ser.
>> > + * @count:      The number of entries that immediately follow this header in the
>> > + *              memory block.
>> > + * @entry_size: The size in bytes of each serialized entry in the block.
>> >   *
>> >   * This structure is located at the beginning of a block of physical memory
>> >   * preserved across a kexec. It provides the necessary metadata to interpret
>> > @@ -51,9 +52,10 @@
>> >  struct kho_block_header_ser {
>> >  	u64 next;
>> >  	u64 count;
>> > +	u64 entry_size;
>> >  };
>> >  
>> > -static_assert(sizeof(struct kho_block_header_ser) == 16);
>> > +static_assert(sizeof(struct kho_block_header_ser) == 24);
>> >  static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>> >  	      __alignof__(struct kho_block_header_ser) == 8);
>> 
>> The above change goes away once my comment on the previous patch 
>> is addressed.
>> 
>> >  
>> > diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
>> > index 2f4fb9c63942..6f12f5037ea5 100644
>> > --- a/include/linux/kho/abi/kexec_handover.h
>> > +++ b/include/linux/kho/abi/kexec_handover.h
>> > @@ -41,7 +41,7 @@
>> >   *   restore the preserved data.::
>> >   *
>> >   *     / {
>> > - *         compatible = "kho-v3";
>> > + *         compatible = "kho-v5";
>> >   *
>> >   *         preserved-memory-map = <0x...>;
>> >   *
>> > @@ -62,7 +62,7 @@
>> >   *     };
>> >   *
>> >   *   Root KHO Node (/):
>> > - *     - compatible: "kho-v3"
>> > + *     - compatible: "kho-v5"
>> 
>> These are just examples, don't update them.
>> 
>> >   *
>> >   *       Identifies the overall KHO ABI version.
>> >   *
>> > @@ -90,7 +90,7 @@
>> >   */
>> >  
>> >  /* The compatible string for the KHO FDT root node. */
>> > -#define KHO_FDT_COMPATIBLE "kho-v4"
>> > +#define KHO_FDT_COMPATIBLE "kho-v5"
>> >  
>> >  /* The FDT property for the preserved memory map. */
>> >  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
>> > diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
>> > index 0d2a342ef422..9b148009085e 100644
>> > --- a/kernel/liveupdate/kho_block.c
>> > +++ b/kernel/liveupdate/kho_block.c
>> > @@ -16,6 +16,12 @@
>> >   * array of serialized entries. Multiple blocks are linked together via a
>> >   * physical pointer in the header, forming a linked list that can be easily
>> >   * traversed in both the current and the next kernel.
>> > + *
>> > + * Each block header also records the size of its entries. A newer kernel may
>> 
>> "newer kernel" does not make sense in the documentation comment, as any 
>> kernel can do that. I would suggest "outgoing kernel." 
>
> My understanding that here "newer" kernel refers to a newer kernel version
> rather than incoming or outgoing. So the docs should say something like
> "different kernel versions may have different size of the entry"

Yes, Mike, this suggestion is more clear. Ack.

~Tarun


>
>> By the way, in this series you use the terms "source" and "destination"
>> kernel, whereas traditionally we have used "outgoing" and "incoming."
>> While both conventions work, it would be preferable to maintain
>> consistency.
>
> -- 
> Sincerely yours,
> Mike.

