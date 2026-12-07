Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C298E606A33C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 18:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MhGs3XFs;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iB2pImSf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	Subject:Cc:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=; b=MhGs3XFswKF3Gd
	9//nd6L62Pp4oEf6zIwX4UluoC0tieKXrqr6ppBe8NqxIouAdwFc/pXrk/ViejgYQ/72xk7BYWjUc
	rTba+/pEEVwrz7n8ephzn+XKZffCfl0xjt07oZ0POczU5RCRwEB6dFoAyLlXxLFRUI8ouv5rGO5Ut
	dLAe4dOu78LenzHw0ERgdmm32ZB238e5Y8LxISaAlI4aTr2eEWdahZa00KDh4WYUXJIJOqXnZYpH8
	EALZXxcUynpk1EMYFiudg775cHTeLKxFK8ro2pP6Bm0NXkMGoSop99D+1OQzpATsbp9gWZo3xiBCV
	41JpY5smRH1ov2GxjWkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadeh-00000006vpB-1e4t;
	Mon, 07 Dec 2026 18:41:43 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadef-00000006von-0PCT
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 18:41:42 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1698431a91.3
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 10:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668899; x=1797273699; darn=lists.infradead.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=iB2pImSfCOqdjbaZTjFVMd34yEPaq+8ChbkJCVhuwtxC8VHfLorLFb5zxIE3t5ddlt
         M2tV821vkvBTEeNVuRWZY6lqnvZMPVs2My+Hz1YQL7eKs7fE1qO9stGp92fGDTKF8EiF
         vblLuCgIbyNW21JDoVugpJg272vl+n1bDhfV3wZUSAjyuNoXw/7euGdZB1XDu2ez0IFV
         oWetFX47bVs9P1BStSmEBhLmwGe6eFDGHuy1wtvDp0DjV2qj4Pom1EQFK5NKrpUNmqyj
         Tyl1aPWnVko+fa6aQvS6WMX/g7z+ISvE604IuT2BGSWVI89aKgocD2kCk3sPJwVXeVYl
         ywew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668899; x=1797273699;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=P8v/1qF/2FoCVxmfoEHuNUfQNTASoKHmtEk8nhmHesSEBB750VDyq49twFfqKSFV0/
         bDykCy9xk7DD2INwzpUSTsQnJfdLpk7cF4nD1NNyKbRy+i7I3OInXGiXMMzRgGDBQcTD
         DTnn64V5woIbK903CVTYthhfSWqJTKopHFjGZuAPLDy7dD8KXMMWBBVhR5DxKUkNH0a2
         7SbzqFFYZtUvLVrZfaYPAkUvpO7zlS8r9yAzlVkBHvxM5zxqYUaj3FQbyYh58WjshpkM
         yw5vPiyHyVY3TQUH8nl0UASK1V5SpiW3icZgXCRUblJ68+MmYyXXwbyOfyXcN6c5lUHG
         /vrA==
X-Gm-Message-State: AB4q+uE46nZwwVmGtPtOOoTx6CLULCpB+Tq1SwnlQAdmzEhWckqlSgA0
	CgAew4ZxI4IxKwPmfkC8vNvqonQFf8n8sOM0LvbIra8cKOU/DK9W9sGIkjx1XOmFrg==
X-Gm-Gg: AZFdTZe6nkV5/cq0swr8Y8q27B5xhQ+/NNCVG73gLoo1fJ2zs6oSNF60QgsQ3Md30al
	XJr2tBnxLH7qakHvLZ4QL0ahl/GM6FPDOd9d4BppepMjKPJSHIw44CkD2L3Zg2WMSh3iT9FvKTN
	s00fF/8GkTzOjzBk0WfiKAKb3Gmg8PxQu9PZtqC99WPl7Mulf3gNeHvQlX2zd8cC2FqFe2XS4Fw
	fkFDOxFmislip2qkQTncMneRAG3h3MkW5gtNrxKIfcmSViRNfd2AbcX5p63+0tb3KqFDnhH9jGs
	kTycPhg9lUhWeHlA+WzaaUjJ+8t/FNC1dKwd3KZHRzVJiSpcy8mYSq0VbHvvZSx7PGs0m7mRCUV
	K7N+oGjvz7uqRs2XqyUzE+ytGiA+j+JrIMiTX2dgO35mu3dDnlKa7TSvUV3m6TQFhx/GvxDOR3+
	LXrz1c5N10YvhMWY7IJUeHzTglYc9vPvH9KYoh0oK8SapVtsnBmH1fqNFelnn5eXHqJURPbHfCx
	5pqPFPQFa34dY5BxVIJAjEjGeHyiRikcx1uMslUCvyMGBdSieHFG6rEa/LfHDnU3tWXg8Z/mFS7
	aE0e8nt+4MAuWkv87ExT3291UmpPTHV6uYQDNq9VAzTMiy1Y7HWtZ71hL5CxYLWV
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr10289026a91.47.1796668898533;
        Mon, 07 Dec 2026 10:41:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm406715a91.14.2026.12.07.10.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:41:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:41:35 -0800
Message-Id: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com> <axPPWzneNOTaBbiA@wunner.de>
In-Reply-To: <axPPWzneNOTaBbiA@wunner.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_104141_136237_39F50F1C 
X-CRM114-Status: GOOD (  25.13  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
>> My plan is to keep reserving DPC Control in pci_dpc_init()
>
> I'd be fine with that.  An alternative approach would be to allow
> multiple calls to pci_saved_caps_finalize() and have it reallocate
> the buffer if necessary.

I'd prefer to keep a single finalize. Eventually I'd like to fail
creating the pci_dev if allocating the saved state fails, so that no
code has to handle the saved state sometimes not being there. That's
much easier if every allocation happens early during device setup, and
allowing later finalizes would make it harder.

>> and have
>> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
>> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
>> behavior of restoring DPC Control only after the DPC service has bound
>> to the port.
>
> We've changed this cycle how the kernel decides whether to instantiate
> a DPC port service:  The check at the top of dpc_probe() is gone.
> There's now only a check in get_port_device_capability() and it's very
> small:
>
> 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
> 	    host->native_dpc)
> 		services |=3D PCIE_PORT_SERVICE_DPC;
>
> So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
> pci_find_host_bridge(pdev->bus)->native_dpc".
>
> Those changes are queued on the pci/aer branch:
>
> https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=3D=
aer

Nice, that's much simpler than a flag, thanks.

>> The one difference is that pci_save_state() would read DPC Control on
>> every port with a DPC capability, since saving reads every reserved
>> register. My understanding is that a read doesn't count as modifying the
>> capability, but I could gate the save on the same flag if you'd prefer.
>
> Either way is fine, but perhaps checking the flag is more consistent
> since you have to check it in pci_restore_state() as well.

At the end of the series, the saving becomes dead simple: one pass that
reads every reserved DWORD. I'd prefer to keep it that way without any
per-capability logic if possible.

But since native_dpc is set when the host bridge is created, before any
devices below it are enumerated, I think I can get the consistency you
want by applying the check at reservation time instead. pci_dpc_init()
would reserve DPC Control only if the host bridge has native_dpc set.
Then the register is neither saved nor restored on ports where firmware
kept control of DPC, and save and restore need no DPC-specific checks at
all.

