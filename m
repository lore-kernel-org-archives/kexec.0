Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B491606A325
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t66k9zc+;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QFyVnCon
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=; b=t66k9zc+SPafg9uOhLVtG1a7CF
	iBiCeVJ+WJr7Ekcgq3WpKlVDG0+MNpae1ryQkT+BqsDKMZ+KycY6VUlD2ARRZ6qWhbqyuFsLwBYZD
	VuIC+X8OpRDKrxJAJyFDxLS5/k5jCgfky90PAxZy0X8cWrtmlFUqZOw51o6Y+pkkphPNB60ZnFxJ6
	P5XuYa4LtcJ3xOvfma9HR6Vi3uVZaoaHdg9i3TPdrlnRJGB/zIilwG7JdTuvZnV4nBuGD4Pg3fumc
	lT6ZNEkgAG//ay45EW3Ps3gNzWlENUuXB9k4QbtirB16n5IlQLubzhOI94uMkM4wtBhBjqMLTNfPU
	ixypF0eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8v-0000000Aylb-0UQl;
	Wed, 02 Dec 2026 10:00:53 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8r-0000000Ayg1-21p6
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:52 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c508bafaddfso974273266b.1
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205646; x=1796810446; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=QFyVnConukBs2GOIf7hmRFHWcWmS6DTijr5JtI2Mn/nAC3lhLi/4VXX+vr94bHbCLR
         4oIoblT8lnD9kt8k3cqlt07EEem6FasPclcekOI+v8hkg0ACBS8HW21476NxZ0N7Jjga
         l12dzaH7j6d+MRX9kVbEIDKciJICqaHqe8PkAz+42rzdaKYQpEUtCl+lVCPDF1BQgU6A
         b1EdcLQD4N2IfP8anV7Yulnokm4F/Id+2RxhxXNvBnjbo2vy1bPZWT8XpQg2FOjZeGG0
         UK8ivhBr/l3yhgYMkgQEFwmGi2pJ9D3+bj7rFtX9evT0IgTywfyXckVbC76KOSFGoMdi
         ToNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205646; x=1796810446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=QEjl/byy4y+7gSlGj6zzQSfBZRtU0MO/zyWglOTGFn2Zie6h8gbJWFaGiEkc+NAZjT
         5OB++DVK5jeX6xAqAjN4/6OxBnhkMtcOf4yhZvYVHoQ07pyExu2vR/B1Fm8BHgR4c/b/
         q4xAwS/DaqLS4Oyr+URltQJZ4y9JDNaib3xeK5RtTj5HJ5RbFnLzzSnXq3E87XZx8F+/
         0A1bWq/wDsMjtZA57o4fk2YyOMp47QbdPl3xvPmwDd+RQt9Mmy7x13hlEpd5zr+p4sJ+
         DmP9uCz+n1hJ+61C6W/bXMKdEfPxC0Ev+0TXONwEcCVZMx9CGuMAhVcauw0VCgeLoySg
         M/2Q==
X-Forwarded-Encrypted: i=1; AL+hErExH8hHAyJnrxOmJnY2mTybg/h5LqIh26sLE84Kr5kWDemShlPYHaTxte2FMC4eDHE8E4ImFg==@lists.infradead.org
X-Gm-Message-State: APuU4Z//zgPSeKxb2C3HRPg8ekmiNVmiimpKa9YqqtloinOGFmGC5MjI
	kypDDDh6p0aMasUM0OZv2dyoLR4U+etX+w9n/30ALvEZSAUtcx6A3U4wiizJfHwsON2bYEHorB5
	yf87m2i+g5Z7+XN9Y5g==
X-Received: from ejde23.prod.google.com ([2002:a17:906:817:b0:c3f:cc01:4b71])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2531560266b.31.1796205645960;
 Wed, 02 Dec 2026 02:00:45 -0800 (PST)
Date: Wed, 02 Dec 2026 10:00:45 +0000
In-Reply-To: <2vxz8q2fwhqj.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-19-tarunsahu@google.com>
 <2vxz8q2fwhqj.fsf@kernel.org>
Message-ID: <9huzpkvk3stu.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 18/19] mm: memfd_luo: Add feature header to struct memfd_luo_folio_ser
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020049_593396_7A91CC77 
X-CRM114-Status: GOOD (  15.58  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Precede each serialized folio entry in the preserved memfd folio array
>> with struct kho_ser_hdr via DECLARE_KHO_SER so future per-folio memfd
>> features can append fields to struct memfd_luo_folio_ser without breaking
>> compatibility between adjacent kernels.
>>
>> Allocate the preserved folio array using kho_ser_size(memfd_luo_folio_ser)
>> per entry and initialize each entry feature header in
>> memfd_luo_preserve_folios(). On the incoming path in
>> memfd_luo_discard_folios() and memfd_luo_retrieve_folios(), validate each
>> entry feature header with kho_ser_validate() and advance between entries
>> using fhdr->size so entries written with a different feature layout are
>> traversed accurately.
>
> No. The flags in each folio entry is a part of memfd's ABI. These flags
> don't have an ABI of their own. If the layout of memfd_luo_folio_ser
> changes, it goes in the memfd_luo_ser flags.
>
> Doubling the memory needed to preserve a memfd is not acceptable.

Based on recent discussion in hypervisor liveupdate meeting, we decided to omit
the kho_ser_hdr for collection entries and we will handle any changes to
their ABI by their parent structure. So for pci_dev_ser changes will be
handled by pci_ser feature header. and similarly memfd_luo_folio_ser
changes will be handled by memfd_luo_ser which is aligning with your
comment above.

I want to discuss on this approach, same I raised here [1]

collection entry that are allocated by kho_block can easily be
deserialized as kho block layer has entry_size that is also handed over
by previous kernel hence the current kernel can deserialize those
entries based on entry_size. There are no problem in this. (even
rollback is safe as well)

Collection entries that are allocated by kho_vmalloc, are part of an
array which resides inside a folio of order (= # of folios * sizeof(memfd_luo_folio_ser)).
During time of deserialization, kho_restore_vmalloc will just give the
array of pages (a folio) that should be deserialized in array of
collection entry which is memfd_luo_folio_ser, direct type cast with +1
in loop will not work as the size of memfd_luo_folio_ser might differ
across kernel. So, Like I suggested to have collection entry size in the
parent structure (folio_ser_entry_size) is acceptable design here?

struct memfd_luo_ser {

       ...
       <kho_vmalloc ptr>
       u64 folio_ser_entry_size;
}

~Tarun

[1]: https://lore.kernel.org/all/9huzmrrbpb7w.fsf@tarunix.c.googlers.com/

>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

