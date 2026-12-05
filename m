Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2F9606A31F
	for <kexec@archiver.kernel.org>; Sat,  5 Dec 2026 21:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5CD6SEs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qDo+XyOX7XeNlBnkIuGp67YTov2fCVcIaVArAHDHB38=; b=o5CD6SEsATCFwzufmkGMSnr//O
	nmwuK+MsxcWcRg7UUUh29yfq1sHN20EpGRrfRvZFvBarJXZ1iSULiqd2/GU/8ZwiDBGzZWBR3SUId
	LTFm1kEJzpxVe34OyMnG0cqm/rxGTQB2sGeeg2jz4GcGwDi19ntlzljwWObscXwBIlwRDXxzMJlaN
	dRY/lfsxiTmVND5asrRaoZS04YdgFu6mP0AXG3Vpm03g2vtIZOUmBUveHDdWVSsAMrBoAxcp7V/Ss
	Q8+E3NrtO+SZuO6qCcrPJJIKKBn3H0YfcfjImJNTEN6hVuyODRBInfMsOjbgsaJ20+MTndwefNA49
	CXGa0ePg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxDu-00000002tSo-1IRK;
	Sat, 05 Dec 2026 21:23:14 +0000
Received: from mailout1.hostsharing.net ([83.223.95.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxDq-00000002tSA-0imQ
	for kexec@lists.infradead.org;
	Sat, 05 Dec 2026 21:23:12 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 1ACD434E;
	Sat, 05 Dec 2026 22:22:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id EB8DC606FACF; Sat,  5 Dec 2026 22:22:58 +0100 (CET)
Date: Sat, 5 Dec 2026 22:22:58 +0100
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
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
Message-ID: <axSAst7RrbhjpzKg@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106004218.604799-5-dmatlack@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_132310_423745_99C0ACD4 
X-CRM114-Status: GOOD (  21.67  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
> +static void pci_reserve_pcie_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	if (!pci_is_pcie(dev))
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		unsigned int off = dev->pcie_cap + pcie_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u16));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

The code comment in pci_reserve_saved_cap() says that in the
"off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
"silently", but here it fails with an error message?

The other two error cases in pci_reserve_saved_cap() are both
caused by programming errors which result in a WARN splat.
An additional error message probably doesn't add much value.

So maybe get rid of the error message?

> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
>  	 */
>  	pci_bridge_reconfigure_ltr(dev);
>  
> -	cap = (u16 *)&save_state->cap.data[0];
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		u16 reg = pcie_saved_regs[i];
> +		u16 val;
> +
> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
> +			pcie_capability_write_word(dev, reg, val);
> +	}
>  }

The API would be more fun to use if the return value wouldn't have
to be checked, e.g. if the following was possible:

	pcie_capability_write_word(dev, reg,
				   pci_read_saved_cap_word(dev,
							   dev->pcie_cap + reg);

Or alternatively:

	val = pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
	pcie_capability_write_word(dev, reg, val);

Naively, one would assume that the purpose of the if-condition is to
check whether the word has actually been saved before.  But that's
not what the if-condition does.  It once again checks for programming
errors or a nonsensical location of the PCIe Capability.  Perhaps
it's okay to just return 0 in that case and emit a WARN splat
(or fail silently for the nonsensical location).

> +++ b/drivers/pci/quirks.c
> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
>  		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>  		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>  			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
> -
> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
> -			return;
> -
> -		/* Save PCIe cap */
> -		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
> -		if (!state)
> -			return;
> -
> -		state->cap.cap_nr = PCI_CAP_ID_EXP;
> -		state->cap.cap_extended = 0;
> -		state->cap.size = size;
> -		cap = (u16 *)&state->cap.data[0];
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>  	}
>  }

Took me a while to understand why these lines are no longer needed
(the explanation is buried in the commit message) but this is a neat
simplification.  Same for the ASPM changes.

Thanks,

Lukas

