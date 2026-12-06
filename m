Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72988606A322
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKn9ZPJ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XiWuagX0WuZLpnk92PhYRrN38pcaY0leP4evGn53wFg=; b=LKn9ZPJ8wFNexP6SLlfVk7X162
	OUINsyFHzI9tF/mEyf5rGi0ASaM++DSgMoo6DTO/CThD6xLCu/dP6x7vkQSYDxjfySAe64dWeJSA4
	tIBYvfhIrFlgA2Mgf8jP18lVOXkn9BzbJOZ6C30+enX6wIQI2mSAMx/6npX+0a9zcicl/FuT4tfCe
	fbX/WTSXG36wkUsJM3YPZ+9++hRmnj1UF2vrrDtoP4eGtvZwwxc9xDOlBROGAii/HcvsQB9SanTrl
	TH6NoZWU6aeRexPxORZ5gDeg1XDUsUyJ2yBpKkst/6CL8RSSiZeGS/bzgC+V7H06ThdfhHm0b95uf
	7Gv0y84A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAbX-00000003Xs6-2H59;
	Sun, 06 Dec 2026 11:40:31 +0000
Received: from mailout2.hostsharing.net ([2a01:37:3000::53df:4ee9:0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAbU-00000003Xre-06rc
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 11:40:30 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 6E0E578C9;
	Sun, 06 Dec 2026 12:40:23 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5573260208B4; Sun,  6 Dec 2026 12:40:23 +0100 (CET)
Date: Sun, 6 Dec 2026 12:40:23 +0100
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
Subject: Re: [PATCH v2 08/17] PCI/AER: Save AER state in the saved capability
 store
Message-ID: <axVJp-ZdbKErCpdd@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-9-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106004218.604799-9-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_034028_232964_EFB1A3FE 
X-CRM114-Status: GOOD (  14.81  )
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:09AM +0000, David Matlack wrote:
>  void pci_restore_aer_state(struct pci_dev *dev)
>  {
> -	int aer = dev->aer_cap;
> -	struct pci_cap_saved_state *save_state;
> -	u32 *cap;
> +	unsigned int i;
>  
> -	if (!aer)
> +	if (!dev->aer_cap)
>  		return;
>  
> -	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
> -	if (!save_state)
> -		return;
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++)
> +		pci_restore_cap_dword(dev, dev->aer_cap + aer_saved_regs[i]);
> +}

I'd keep the local "aer" variable, both here and in pci_save_aer_state(),
it makes the diff smaller and easier to review and avoids multiple
dereferences of dev->aer_cap (unless the compiler avoids that
automatically).

> +static void pci_reserve_aer_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++) {
> +		unsigned int off = dev->aer_cap + aer_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u32));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve AER save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

Same comment as before, the error message seems gratuitous because
either a WARN splat is emitted by pci_reserve_saved_cap() or it's
supposed to fail quietly per the code comment in pci_reserve_saved_cap().

Thanks,

Lukas

