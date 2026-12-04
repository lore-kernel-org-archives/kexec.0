Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A5D606A335
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 12:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1fhepro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HsSL0dNVgFyhwKDcqnqpCfcbtzGsxtEHom96x1UNREs=; b=X1fheproqurZbbRQtpHCRneS0N
	I6493xsFrhY36FFZZmVmVgWk7J+JDKHkpMmNLvzeNZuRPKv0s3qLWRgRh9IPuuDYZsIvfQVwaPdfN
	j0rnoaDYWzIlf8pve/A4qgOCYljYX8OWjfbt4Sl0ygUb0GqM/+Ya9HgE9kimqXwSa0cjotLN+WSUu
	qxX083Q7vjk8N9ytrCri23bnF+isDSLKKcPhQAu4Gq9lK1K/pJwB9bwu02Z+NLVyBXu4wHtmnGAMa
	i3yPFA9CstAQt9cjvfEgveRuu7pILXLvvZzueriKNhbhP2q1dHwwEDqDYWaJb07ns4aie4GXYRXph
	TqmqS2Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSEC-00000000FRS-1F3P;
	Fri, 04 Dec 2026 12:17:28 +0000
Received: from mailout3.hostsharing.net ([144.76.133.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSE7-00000000FMl-0yYB
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 12:17:26 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 05CC7C91;
	Fri, 04 Dec 2026 13:17:20 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id BC679600E3FE; Fri,  4 Dec 2026 13:17:19 +0100 (CET)
Date: Fri, 4 Dec 2026 13:17:19 +0100
From: Lukas Wunner <lukas@wunner.de>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Alexander Graf <graf@amazon.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
Message-ID: <axKvTxQBpof4aS5u@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106004218.604799-3-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_041724_584910_FE5549C7 
X-CRM114-Status: GOOD (  20.73  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> Embed the bitmap in struct pci_dev rather than allocating it. Every
> device needs one during enumeration, so allocating it separately saves
> nothing and only adds a failure path that every caller has to tolerate.
> The values remain the one allocation, since their number is not known
> until enumeration is complete.

Pardon for being dense, but I don't understand the last sentence
in that paragraph at all.

> +++ b/include/linux/pci.h
> @@ -334,6 +334,35 @@ struct pci_vpd {
>  	u8		cap;
>  };
>  
> +/*
> + * Reservations are tracked for the largest configuration space a device can
> + * have, since quirks can still change pci_dev.cfg_size after the device has
> + * been enumerated.
> + */
> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
[...]
> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
> +};
> +
>  struct irq_affinity;
>  struct pcie_bwctrl_data;
>  struct pcie_link_state;
> @@ -521,6 +550,7 @@ struct pci_dev {
>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>  	struct hlist_head saved_cap_space;
> +	struct pci_saved_caps saved_caps; /* Saved capability registers */

A few thoughts:

* The first 64 bytes of config space (the Type 0 or Type 1 Configuration
  Space Header) are already stored in saved_config_space[].
  Yet saved_caps allocates bits for those dwords.  It would be nice
  to replace saved_config_space[] with the new store for consistency
  and to avoid wasting those bits in saved_caps.

* Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
  config space.  Can we somehow avoid allocating the extra
  (4096 - 256) / 4 = 960 bits = 120 bytes?  Or do you think that's
  not worth it?  If you think it's not worth it, maybe document that
  design decision in the commit message?

Thanks,

Lukas

