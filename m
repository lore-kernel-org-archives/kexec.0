Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0F4606A32C
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 07:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=44+g6tQM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Kc4XYfoLrl7vS/CC6uEXGF2sRZhXZFRdfNgYdiNKSw=; b=44+g6tQMJ2u4s3Qk3XaX8dM6iG
	RnCq2aSvcZKZDfneMtQznA2XpauGL8H4ob1lolHd6V3OalGufVFakVX3oNT6uP4Fbh3LqcnSo0OpD
	5L0T9Dbv/4nyOuxrncC5tZC9Weegf9Zk7LEO9kveXoPzwexSiRjPltKGzRQmAcVRJqexbJGGOQnIs
	CxIKehxzYCw8BD8UIsI0DmIIjzOYPSU/MaPW8RRZzZxgplDYLqynLIR5XHz6gI41MR7ZVP/eCCOzF
	h6j7jhhryM0HzlFEOTld7+pB8jGUTMU7LlZLD+IGL7KloiHrLKRt//Tt+dOIT3d9IYVSqg3QLD0eQ
	80v/EEzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1dN-0000000DmVK-1Qxi;
	Thu, 03 Dec 2026 07:53:41 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1dK-0000000DmUr-2a6P;
	Thu, 03 Dec 2026 07:53:38 +0000
Date: Wed, 2 Dec 2026 23:53:38 -0800
From: Christoph Hellwig <hch@infradead.org>
To: David Matlack <dmatlack@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>,
	Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Paul Walmsley <pjw@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>,
	kexec <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
Message-ID: <axEgAvVcYmO606II@infradead.org>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org>
 <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:22:05AM -0800, David Matlack wrote:
> On Tue Dec 1, 2026 at 11:18 PM PST, Christoph Hellwig wrote:
> > On Wed, Dec 02, 2026 at 12:39:38AM +0000, David Matlack wrote:
> >> From: Vipin Sharma <vipinsh@google.com>
> >> 
> >> Export liveupdate_register_file_handler() and
> >> liveupdate_unregister_file_handler() so that drivers built as modules
> >> can register Live Update file handlers.
> >
> > I don't see any such driver in this series.  And the diea of allowing
> > reandom drivers to register this information feels wrong.
> 
> The user in this series is the test driver added in patch 10
> (tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c),

Which of course does not count as a user.  It's just code you make up,
not real code.

> which the selftests build as a module and load in the kernel. The other
> user will be vfio-pci, from the VFIO Live Update series, which is where
> this patch comes from:
> 
>   https://lore.kernel.org/kvm/20260714151505.3466855-1-vipinsh@google.com/
> 
> To address the concern about random drivers, I see two options:
> 
>  A. Restrict these exports to the modules that need them, i.e.
>     EXPORT_SYMBOL_FOR_MODULES(..., "vfio-pci,luo_pci_test_driver").
> 
>  B. Make the test driver built-in, behind a Kconfig option like the
>     existing CONFIG_LIVEUPDATE_TEST, and drop this patch from this
>     series. vfio-pci would still need exports though.
> 
> Can you say more about what your concern is?

The concern is to add dangerous exports without in-tree actual users.

> Is it mainly about which
> modules can call these functions, or about drivers registering Live
> Update file handlers at all? If it's the latter, I'd like to understand
> it, since that's how drivers like vfio-pci are expected to preserve

The main concert is adding it without a real user, which is a complete
no-go.  But even with a user like vfio-pci (which should have been part
of the series) this looks dangerous enough to not be exported globally.

---end quoted text---

