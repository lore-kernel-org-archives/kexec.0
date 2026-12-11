Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E034606A31A
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 18:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pTnriXCI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nzaXWUaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=; b=pTnriXCIjPW8eE
	WpD9W4NrocqIG0yig1yDXMXwtZaZnUvQKLdEO0f7K8gfsw3BvsZskaq5Pw4SpDR1J8Afi/5IKhJUV
	iEiXRBK9bM/uq+6+St2T/d3fS9zNwR3tiEjrjCQ57sw1Bnjyes7i65/QeNJA8hJinsjGobc2g/dmx
	r7oL9/jWDuKGnLB4LfPiOxaPia1+7os9hbCkcc8M1v3kY1RXct7oZpJ3/mZfLJBoRmBqoqi4bSs6/
	JcvvF3NtzAIXLAoSs4FPhrBxFJGRKU5XPB3KsS9lQWTcwNYVXz+2C+/OVM7PMiHukxV0cidOq2tez
	qwP50aLZCaCkz5X11NHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc57R-00000001agn-2YOi;
	Fri, 11 Dec 2026 18:13:21 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc57O-00000001afh-2o7b
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 18:13:20 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f03eeda984so7147515ad.2
        for <kexec@lists.infradead.org>; Fri, 11 Dec 2026 10:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797012796; x=1797617596; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=nzaXWUaF4O1TZ1hAp6sNoTrv4TzWUJDNrGXRPjuqfMEhjI6rjw9mU23vpZOTw5PgYr
         LJP6LMNhJJ0jcHyUAY79Qq/D+9J5bAsVFP3jVWSOGTT28p2yTgFaxFono8ThhNU4tcdD
         vz9TKf7UPrbGXESyAEM2QuEx2xdfrlkRMEwSjxvA0aMkoO5iqSR+8xH+NObfw3ZOuK8X
         gREu/voYW5FzaN2mCV7ZnGxjZEozWmuj+KKN8Tk05d0kO9kl5LwhK9YcsHlUQu+FgDMq
         FJgwkuLEtj2Rj/IiXbCJaZ56iSoz3TouWcDJBF6E1Uv9UtcnDtSeH2cFh4U22RoAdOaU
         OmVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012796; x=1797617596;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=UNG9+ck1WjltR1o57eYAfJLjZqsexJeVXD6utXqbLgnUTancUawhAUr/T3mrVacV0U
         fYLCEbI2qFa8ZPwnuZvSE8ltm40zGejM7E1i4qggh3+1HrF+aU1wm4t6tcJw3o96kFUh
         /MB0BrYas7ZK985s08+EgO3fAABeKWTCXaimm1kUqBdxL2qm2iqebMRMdG274iUGMB/D
         fsQGlKhmbtdN9+flOzFulP6G1FacDsqaUKeW1yocg7RLdRIMRSg5a7fAF7XZmieUsKIU
         +iIGFJqay/0f1Y/J3Zj9K60iRVqUeS3q36j5/RNUi+CmMIirzmCYtG+0YhxF9gwXb77L
         p5rg==
X-Forwarded-Encrypted: i=1; AL+hErHZ9n18mSV84UraSWgCtycVzSWMZSOUoNWaJmMbC4Yg4JW8MbR420NFmsLVMIX/RCnQGNXbiQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhQ78m00bDKTchELXS58tCmPs4ut5kAewTDgDaRSNGTzcne86R
	DZaZEIrtB1VMDQJNng7XEkd1olarKCfSeV8lLcyhcUpuTwudeGfME/l+f1pjV8qTCg==
X-Gm-Gg: AZFdTZf8L0wT6aawZRZoDOWZegmxmwAM/4zMYmQpKr2y62arwpAeXUdxXnAkEI+nK6u
	WL93gLH4rFMp9ggFNbuD6Jmrif0Jmrf0L3vhkIs19VLAmy1VBUZxurdWeuV9lgnW2Y1hz9BlcAw
	da7ZUuVPW5Z/17MF8ltZf/0Tz7btZm5FVjgptCsTBSsMFJJv5WAHF3MNU2Z32KGIS7FfdWBWJVh
	TlJwSqQASERsy2QK/dGKq4BmMcDyo6EZOWREubOE1IVGYTDRYtGYwqHY39KD6qYRuMuhBwnvZWV
	AyZsWxTpG/eQKMRx0aBocq8cNTByy0yYKr4oLg9kMbq/qn7qs+RXiKthagmQaZmZ50BLjl27RaO
	DFOgcP47yMCVPbQ+RSgreJh5Y99opNbJ/iAWw8qtQwH6YxLaIljZIXnSrzHlY4M5oEmkAVl+3/x
	2bh+zwShshbu6NrkgNUUEvnnlDI5ULTov0e6C176QeFU4wOCb0AX0Z0KxJ71rDhNufvidTcvYfs
	CZWxyZ+vnGucXOpZkrHwi2M1w3F8z21R0Yf9Z2pWvmlp9ks4uOus2/vsXmyPrFYjHpk0kFb03Xp
	lPBoOCwMuugei2qb35zKWDzCEvQoP7Q2JQNjNEQzsSK9XbCv1GJEDUw/EBkEnwyu2S6YyaAWcEo
	kKHmFQ9gGKA==
X-Received: by 2002:a17:903:2b0c:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f47bc42876mr39937765ad.45.1797012796141;
        Fri, 11 Dec 2026 10:13:16 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm23776465ad.5.2026.12.11.10.13.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:13:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:13:14 -0800
Message-Id: <DNI3VD8KKTYH.OUB0S41QAKTU@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_101318_753629_84CE307E 
X-CRM114-Status: GOOD (  14.19  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 8:09 AM PST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been par=
t
>> > of the series) this looks dangerous enough to not be exported globally=
.
>>=20
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

For this series, I'll drop this patch in v2 and make the test driver
built-in instead, as drivers/pci/liveupdate_test.c behind a new
CONFIG_PCI_LIVEUPDATE_TEST option, so the selftests won't need any new
exports.

This patch is also part of the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports. Is your
preference to use EXPORT_SYMBOL_FOR_MODULES() there?

On the concern itself, couldn't a malicious module that is already
loaded corrupt the next kernel with or without Live Update, e.g. by
modifying the kexec image in memory? And that is a broader attack
surface since it affects normal kexec (withou Live Update) as well.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com=
/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@g=
oogle.com/

