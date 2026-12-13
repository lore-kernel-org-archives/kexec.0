Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2B8606A327
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aMJR4/eG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCoY0/p6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g3FBTgLhkuSMhcIvdkUp9YT/4T49c5uJkSL51fY3VVY=; b=aMJR4/eGjzn7zF
	Mxiq9ASVvP7Jtpq6iJDooVpQYTKqA+8nvPWnlmCRlgrjHf1KhuxdCRa1X11fC3FlHSH1AJIUaJQ5A
	OtJwQYD4/6qQjsmHwDNexAZbVVhx6hTXItIAHLKyPIf7j22mmFCA3OreGUKD1lqNVWxkdLy6W8slE
	rsHQs6tbvEHcU+JuD1jzjFlLEKtM76EDkN/oOg4ibyKDW7mSThZ7ggstR8xG3BVtoKogLXrE+7z3s
	kT17wYInODts8QuKuthTEQaTlDJdPQcwvEFiowWb5CgKITnlMyamcMBmhPj1SMB7oAr29o6da2EeA
	VdeplGVtgg3berKrSgtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0H-00000005WfR-2KkS;
	Sun, 13 Dec 2026 18:08:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzm-00000005Vrb-1Q1C;
	Sun, 13 Dec 2026 18:08:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBC3561EF8;
	Sun, 13 Dec 2026 18:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38D61F01563;
	Sun, 13 Dec 2026 18:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185305;
	bh=g3FBTgLhkuSMhcIvdkUp9YT/4T49c5uJkSL51fY3VVY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GCoY0/p6HhJ4SA47gh0B+a6I5wdH0vVb24HNkVnq9ZrulONXxHI8yyDY7+lZfJezG
	 c9bwYtSJWovO46lLAQD4Y5IExBMSsbeoTJR4wqWMV28r5IDj4curFmrtEw41POroM9
	 QT28WzIcBSNo161yTTdkud5Mxrzyeo0zdGRJTey+po5WBpnXiQuW1e/H/cyK0Qkh3b
	 4E4QxZInZlMxpAlnzK+jvgjrkNZ3ISS1V/ZDaptRMoHP/KfSRBK6a13v+KCqcWSSbw
	 1H4zxrQyyYlRlDbCyILRRDdv/hEdVbjBbUzJu/CzwmCSDSSpCJwmmLbczN8wc19+tm
	 Z/eldwFIXaCsg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/18] selftests/liveupdate: Add a test driver for PCI
 Live Update
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-11-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-11-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527478.320979.4027780462094121392.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=787; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=TXAiJb/itA1RjxPddrZBFe2WgVftaC/FeYc8O5TgxG4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8BK9qhvZRBbH2QviJRn531GxtWk9OFMwcvy
 vrgS5OI8CeJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAQAKCRC7dyhM23N6
 3iliD/4r9V22L5f4Oa+Mt/jmEsaW0uuKurKeEjN1Jfw7C1mJ6shr+pUg9BOAJWKlTlv3QvSih/h
 lbX1lLNoPH+oCzfTEwx9Z5tgM3tnVqfOiMm8yrf0U3fibeJphVqTz1pqewkGfGGbnWGeQQD4DrC
 vqi9SU7eQ5i5mVxnBAMbwaE+G2sZPFzC8gr5HHPG7FQIWSPTsO4IuAWgfeQxBW/s7K95hTz8omN
 gFPisVto/qTw5S3xgawaz6xvO76+38oDROXn+9NQmRTR/IDt2fV6PQuTge7/llgetrdKTz4/hxN
 oBuGK/TXto7DctwMB8oU5WZFCgyYXlWahwy+ErODY2VWrcR18wsX/goqQpfjkoWS2YnleMZLggp
 u1vmRRGR0K7BkVcWlcHMcrhoku+1oYcvn5VC3t5eLCsFsaWfsh++ZnAghVHm6m6i3qV3S+JIIHq
 alFULweY7RadUGaaIBEsLVNjk6TPcF0Nff31WUdo7Bjgf7c8JTGbLCcq5IroG+RxQe2xNEf7shA
 jiAuMd86vD9NlGUbSpszhubGXNrjh1NdfX3TVxhXG06e7i2cgaJibHk+b82HMZ2VYZWZ4DeR9zC
 QbODeioo0cWxKqZmwn2F/gebCepvON7gDET1RZuK8rWCS9n0nag3gAO9xsJuccw4aWWYs84pziN
 7jcZs8X5AbEaqdg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:47 +0000, David Matlack <dmatlack@google.com> wrote:
> Add luo_pci_test_driver.ko, a test-only PCI driver that the PCI Live
> Update selftests use to preserve PCI devices. The driver binds to Intel
> 82576 (IGB) devices, such as QEMU's igb device, and hands out a file for
> each of its devices through /dev/luo_pci_test_driver. Userspace can
> preserve these files in a Live Update session, and the driver's Live
> Update file handler then preserves, unpreserves, retrieves and finishes
> the device with the PCI Live Update APIs. Other than enabling the device
> and bus mastering, the driver leaves the device alone, so that tests can
> check how the PCI core treats it.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


