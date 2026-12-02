Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152AF606A32A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 07:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wm/04Bd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h/DoV2WMD+/Yhg1FZAAVdxOJqAToSrEePHCeGyztyQw=; b=Wm/04Bd4I8tiqGQhMictXdvB1n
	x+b15QzKxWTtiEY9Ndd+DmJA7l9gpfQM7+G8HzE0DTJm1eRFYhhVn1wUJdubEQz1CHmLLuzIzVspj
	kcsP58AoMWil07TZ891g8LeCbk8j0YGIVqugeyBoa00Rj6c2Q+Z6ZQ2y4o9sPK/QP5iMjlA9FcIOh
	7o+kH8WZoY9Caxg23+tJKxUERi45ypUDTJPML8zflKhhISmpspmlGTSuC0GJtxQyXMsV3GUAx+PW1
	pKNNXeRHrRyhLiiNbF09Vds1609N59I1ikOdA3qngBWRfi3h/3nUz3V1/d7osRlDfu3wS3mL4B/ej
	v1S65lXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYebo-0000000AUm1-1YRR;
	Wed, 02 Dec 2026 07:18:32 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYebl-0000000AUlF-0B7Y;
	Wed, 02 Dec 2026 07:18:29 +0000
Date: Tue, 1 Dec 2026 23:18:29 -0800
From: Christoph Hellwig <hch@infradead.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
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
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
Message-ID: <aw_GRSQ9qoLhShG4@infradead.org>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202003955.3607156-2-dmatlack@google.com>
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

On Wed, Dec 02, 2026 at 12:39:38AM +0000, David Matlack wrote:
> From: Vipin Sharma <vipinsh@google.com>
> 
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

I don't see any such driver in this series.  And the diea of allowing
reandom drivers to register this information feels wrong.


