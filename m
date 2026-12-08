Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1331606A334
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIPcQMfm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BINqbohSRmvFXw9R10STpPZXSHqh6gaeq7V1idW8bnk=; b=dIPcQMfmomLqTO9Wm9xNce8VWd
	nUsnWkQtuy5TY9JqugtYNg3gmJrdTZwAP2L6WVpw3ZZz5T7HYj6bpAxQaZtFf35nfKzPGoexN8N5G
	nt5zyKp2F4YAUXq/QcGr6SiGoyEi4RKU7JBHeLgP+sWF2dCMF+SfNNSVWqReP2S1E5G5B/6+5wUtC
	ABhZHNBPY8PxQ2ddzRiBYSinV0jADqONF9w9BrL5Rt9w4Spg/g9Dp045vcop4Oaa7QRO1FRahoPYy
	/BAloc4Ec2g+3keD5J9j2GUMWsujFkS9hX17YYLGqxPZkZRZQjhfIdteRALIIpCLCqNKg+qBdCQT4
	Xr0w6ytg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasu9-00000008pFz-14xQ;
	Tue, 08 Dec 2026 10:58:41 +0000
Received: from mailout1.hostsharing.net ([83.223.95.204])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasu4-00000008pCZ-3Ixw
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 10:58:39 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 65E76F4F;
	Tue, 08 Dec 2026 11:58:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5A38E606F4D1; Tue,  8 Dec 2026 11:58:29 +0100 (CET)
Date: Tue, 8 Dec 2026 11:58:29 +0100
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
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
Message-ID: <axfi1ZbP0jth4yl9@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
 <axPPWzneNOTaBbiA@wunner.de>
 <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025837_011840_E98C3F2B 
X-CRM114-Status: GOOD (  25.35  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:41:35AM -0800, David Matlack wrote:
> On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> > On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
> >> My plan is to keep reserving DPC Control in pci_dpc_init()
> >
> > I'd be fine with that.  An alternative approach would be to allow
> > multiple calls to pci_saved_caps_finalize() and have it reallocate
> > the buffer if necessary.
> 
> I'd prefer to keep a single finalize.

Fair enough.

> Eventually I'd like to fail
> creating the pci_dev if allocating the saved state fails, so that no
> code has to handle the saved state sometimes not being there.

Hm, I'm skeptical about that.  Limping on with no saved state
(as we do now) is probably better than not having a pci_dev at all.

> >> The one difference is that pci_save_state() would read DPC Control on
> >> every port with a DPC capability, since saving reads every reserved
> >> register. My understanding is that a read doesn't count as modifying the
> >> capability, but I could gate the save on the same flag if you'd prefer.
> >
> > Either way is fine, but perhaps checking the flag is more consistent
> > since you have to check it in pci_restore_state() as well.
> 
> At the end of the series, the saving becomes dead simple: one pass that
> reads every reserved DWORD. I'd prefer to keep it that way without any
> per-capability logic if possible.

That's fair.

> But since native_dpc is set when the host bridge is created, before any
> devices below it are enumerated, I think I can get the consistency you
> want by applying the check at reservation time instead. pci_dpc_init()
> would reserve DPC Control only if the host bridge has native_dpc set.
> Then the register is neither saved nor restored on ports where firmware
> kept control of DPC, and save and restore need no DPC-specific checks at
> all.

Perfect!

Thanks,

Lukas

