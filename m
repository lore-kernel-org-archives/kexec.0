Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0983606A333
	for <kexec@archiver.kernel.org>; Sat,  5 Dec 2026 08:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1i30KnwL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=agcXenA3WQkAklD3Y3bzBipOip2lPc+pJDXXsMiPiik=; b=1i30KnwL7fmxx+BzQjcPQ1SiqQ
	Oj4nsl9Vb+JL015LKtsZLdE/PVMiFysdXHAo5O89tyyrpuWXzXmBrYOsOzTs8eG/LidKzumWB6GXd
	ILbfmVCTA0eKvwJ9zIUQDp/eN17F9vrV+qoYydnPzQMqvi6O0lJNUecxYZZ7etQEKQu4q0URd0PJq
	wK4cVJJeWCnsK8osEV7gjAjHZhjs9OlpszjJ7P1p9nLnUpH7/uIiEwgQngTcIsEQLf8JpHfomv7Vo
	IlpjYrm8vjG5sGguYiLrtSX9hEbN9eN6DbrgjXd7kkZko+ufFQJt9Ryop+q9TAeIe/nbAbquxosaA
	gfcSppMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlc2-00000002DYR-0FI5;
	Sat, 05 Dec 2026 08:59:22 +0000
Received: from mailout2.hostsharing.net ([2a01:37:3000::53df:4ee9:0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlby-00000002DY0-3wjZ
	for kexec@lists.infradead.org;
	Sat, 05 Dec 2026 08:59:20 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 0FEEC10610;
	Sat, 05 Dec 2026 09:59:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id ECD68602D623; Sat,  5 Dec 2026 09:59:16 +0100 (CET)
Date: Sat, 5 Dec 2026 09:59:16 +0100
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
Message-ID: <axPSZBcskpnb6LxA@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com>
 <axL-e_DkBm68Osg4@wunner.de>
 <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_005919_232472_EDA9F174 
X-CRM114-Status: GOOD (  14.93  )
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

On Fri, Dec 04, 2026 at 03:22:45PM -0800, David Matlack wrote:
> On Fri Dec 4, 2026 at 9:55 AM PST, Lukas Wunner wrote:
> > On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> >> +/**
> >> + * pci_write_saved_cap_word - change the saved value of a 16-bit register
> >> + * @dev: the PCI device
> >> + * @off: offset of the register in configuration space
> >> + * @val: value to save
> >> + */
> >> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u16 val)
> >
> > Another naming issue:  "write" sounds like something is written to
> > config space.  You're actually updating the saved config store.
> >
> > Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?
> 
> How about get/set?
> 
> I'd like to avoid "retrieve" since patch 17 already uses it for Live
> Update, where it means something else
> (pci_liveupdate_retrieve_saved_state()).

get/set seems fine.  My thesaurus otherwise only lists "fetch" (for
"retrieve") and "stash", "cache" (for "store") as viable alternatives.

Thanks,

Lukas

