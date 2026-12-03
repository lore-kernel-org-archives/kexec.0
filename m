Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D10606A687
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 11:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKn6ZUJl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBFb26v6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=; b=jKn6ZUJleP03+w2DLdaifQ7Pkl
	AoY8cx4Tai9xr3itQMWveBb9Q/rbX1ajykG+ZPRxQtiBNiP5cgtMexm5apXcb8wT+qfdYhNYlq8Jv
	4AqL8SGqzoZTKR7hibqSONzXFvUrFU9+FWvU/KvTiBwbL0e83/OcuKzal+8wbQZ6CRleVKj95QJsr
	X349w1hhanqPeM1S3Jn3jmCvrgt6R3fP2pblqymbhdP9UJF4noAfpMEJ0GokA6Xc6LT8wkAh2dsCp
	QogXvhwhbiuQ58r6aMj+hwzVW2H5IUKhzTmBASt/Yly+fZbSPUrsSVqYvk6FDuuEtWxYA3dJtFHd/
	tY65QNDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4mv-0000000EMQb-48dZ;
	Thu, 03 Dec 2026 11:15:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4mr-0000000EMPT-2sRU;
	Thu, 03 Dec 2026 11:15:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF110626EB;
	Thu,  3 Dec 2026 11:15:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B61F00898;
	Thu,  3 Dec 2026 11:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296540;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=iBFb26v6WBebih0XRybk1FN2/D7IsiH8setvPUwxk3h7NzQzkO57M01m1VzLIjjAd
	 c/EZu8sq+OeFuhIU5g52A9Pw777y/W5FJ7BtaWB8xEoZciGlc+4+cnBgI6mAkoibul
	 jXEHxcyfJeGMor25tf6zYiRSG/HJ5E+m5DW8YUkXBhORds6BpcTD22lkOH4nb+/wxN
	 PVT3GmEw+QRaHff1I2oj0OEk1ITs7vVoOtIuH8eFpHnLzARIk90pdPWziEdZuF8woP
	 g9C0qnLItjASn57zQXNpOCp0CmRiNFl5FGkZomU/BCwXl9drW9Lylh4M/Ns1gmSByO
	 PPpdeSCSB+rfA==
From: Pratyush Yadav <pratyush@kernel.org>
To: tarunsahu@google.com
Cc: Pratyush Yadav <pratyush@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,
  robin.murphy@arm.com,  maz@kernel.org,  will@kernel.org,  David Matlack
 <dmatlack@google.com>,  Alexander Graf <graf@amazon.com>,
  seanjc@google.com,  jgg@nvidia.com,  loganodell@google.com,
  arnd@arndb.de,  dwmw2@infradead.org,  baolu.lu@linux.intel.com,  Bjorn
 Helgaas <bhelgaas@google.com>,  oupton@kernel.org,  alex@shazbot.org,
  gle.com@google.com,  pbonzini@redhat.com,  Andrew Morton
 <akpm@linux-foundation.org>,  kevin.tian@intel.com,  joro@8bytes.org,
  kvmarm@lists.linux.dev,  linux-pci@vger.kernel.org,
  kexec@lists.infradead.org,  kvm@vger.kernel.org,  iommu@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  skhawaja@google.com,
  sagis@google.com,  linux-arch@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
In-Reply-To: <9huzjylro1lw.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Wed, 02 Dec 2026 20:43:07 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-6-tarunsahu@google.com>
	<2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com>
	<2vxz7bhrvrx1.fsf@kernel.org> <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Date: Thu, 03 Dec 2026 11:15:32 +0000
Message-ID: <2vxzqzfyty23.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
>
>> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>>
>>> Pratyush Yadav <pratyush@kernel.org> writes:
>> [...]
>>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>>
>>>> That's not number of flags, that the number of bits in the bitmap.
>>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>>> + nr_optional.
>>>
>>> I could think three name
>>>
>>> KHO_SER_FLAGS_SIZE
>>> KHO_SER_FLAGS_LEN
>>
>> This one sounds the best to me.
>
>
> Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

Yes.

>
> I will wait for others if there are no objections.
>
> ~Tarun
>>
>>> KHO_SER_FLAGS_WORDS
>>>
>>> which one is more clearer?

-- 
Regards,
Pratyush Yadav

